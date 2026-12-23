package com.erp_cloud.controller;
import java.util.Map;
import org.springframework.jdbc.core.JdbcTemplate;
import com.erp_cloud.common.exception.BusinessException;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.erp_cloud.dto.ErpArBadDebtPageDTO;
import com.erp_cloud.dto.ErpArBadDebtSaveDTO;
import com.erp_cloud.service.ErpArBadDebtService;
import com.erp_cloud.entity.ErpArBadDebt;
import com.erp_cloud.vo.ErpArBadDebtVO;
import com.erp_cloud.common.result.Result;
import com.erp_cloud.common.log.Log;
import io.swagger.v3.oas.annotations.Operation;
import jakarta.validation.Valid;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.ArrayList;
import java.util.List;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 坏账计提 Controller
 */
@io.swagger.v3.oas.annotations.tags.Tag(name = "坏账计提管理", description = "坏账计提管理")
@RestController
@RequestMapping("/erp_ar_bad_debt")
public class ErpArBadDebtController {
@Autowired
    private JdbcTemplate jdbcTemplate;


    // Service 注入无条件保留（理由见 import 区注释）
    @Autowired
    private ErpArBadDebtService erpArBadDebtService;
    @Autowired
    private com.erp_cloud.common.util.DictTexts dictTexts;
    // <gen:begin key="controller-body">

@Operation(summary = "分页查询坏账计提")
@PostMapping("/page")
public Result<Page<ErpArBadDebtVO>> page(@RequestBody ErpArBadDebtPageDTO dto) {
    Page<ErpArBadDebt> page = new Page<>(dto.getPageNum(), dto.getPageSize());
    LambdaQueryWrapper<ErpArBadDebt> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(ErpArBadDebt::getId);
    erpArBadDebtService.page(page, wrapper);
    Page<ErpArBadDebtVO> voPage = new Page<>();
    BeanUtils.copyProperties(page, voPage);
    List<ErpArBadDebtVO> records = page.getRecords().stream()
            .map(e -> {
                ErpArBadDebtVO vo = new ErpArBadDebtVO();
                BeanUtils.copyProperties(e, vo);
                return vo;
            })
            .toList();
    voPage.setRecords(records);
    return Result.ok(voPage);
}

@Operation(summary = "导出坏账计提 Excel（按查询条件过滤；不传条件导出全部）")
@PostMapping("/export")
public ResponseEntity<byte[]> export(@RequestBody(required = false) ErpArBadDebtPageDTO query) throws IOException {
    // 复用列表页的筛选口径：导出的行必须和用户在页面上看到的一致，
    // 否则「筛出 20 条、导出 2000 条」会被当成 bug。
    LambdaQueryWrapper<ErpArBadDebt> wrapper = new LambdaQueryWrapper<>();
    if (query != null) {
    }
    wrapper.orderByDesc(ErpArBadDebt::getId);
    List<ErpArBadDebt> rows = erpArBadDebtService.list(wrapper);
    try (Workbook wb = new XSSFWorkbook(); ByteArrayOutputStream bos = new ByteArrayOutputStream()) {
        Sheet sheet = wb.createSheet("坏账计提");
        Row header = sheet.createRow(0);
        header.createCell(0).setCellValue("客户");
        header.createCell(1).setCellValue("编码");
        header.createCell(2).setCellValue("名称");
        header.createCell(3).setCellValue("负责人");
        header.createCell(4).setCellValue("是否启用");
        header.createCell(5).setCellValue("发票号码");
        header.createCell(6).setCellValue("币种");
        header.createCell(7).setCellValue("应收金额");
        header.createCell(8).setCellValue("排序");
        header.createCell(9).setCellValue("状态");
        header.createCell(10).setCellValue("备注");
        header.createCell(11).setCellValue("责任人");
        header.createCell(12).setCellValue("优先级");
        header.createCell(13).setCellValue("来源");
        header.createCell(14).setCellValue("版本");
        header.createCell(15).setCellValue("生效日期");
        header.createCell(16).setCellValue("失效日期");
        header.createCell(17).setCellValue("附件数");
        int rowIndex = 1;
        for (ErpArBadDebt e : rows) {
            Row row = sheet.createRow(rowIndex++);
            row.createCell(0).setCellValue(cellNum(e.getCustomerId()));
            row.createCell(1).setCellValue(cellText(e.getCode()));
            row.createCell(2).setCellValue(cellText(e.getName()));
            row.createCell(3).setCellValue(cellText(e.getOwnerName()));
            row.createCell(4).setCellValue(cellNum(e.getIsEnabled()));
            row.createCell(5).setCellValue(cellText(e.getInvoiceNo()));
            row.createCell(6).setCellValue(cellText(e.getCurrency()));
            row.createCell(7).setCellValue(cellNum(e.getReceivableAmount()));
            row.createCell(8).setCellValue(cellNum(e.getSort()));
            // 字典列导出中文标签，与页面显示一致；null 写空串，不能落成字面量 "null"
            row.createCell(9).setCellValue(e.getStatus() == null ? "" : dictTexts.label("sys_status", String.valueOf(e.getStatus())));
            row.createCell(10).setCellValue(cellText(e.getRemark()));
            row.createCell(11).setCellValue(cellNum(e.getOwnerId()));
            row.createCell(12).setCellValue(cellNum(e.getPriority()));
            row.createCell(13).setCellValue(cellText(e.getSource()));
            row.createCell(14).setCellValue(cellText(e.getVersion()));
            row.createCell(15).setCellValue(cellText(e.getEffectiveDate()));
            row.createCell(16).setCellValue(cellText(e.getExpireDate()));
            row.createCell(17).setCellValue(cellNum(e.getAttachmentCount()));
        }
        wb.write(bos);
        String fileName = URLEncoder.encode("坏账计提.xlsx", StandardCharsets.UTF_8).replace("+", "%20");
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename*=UTF-8''" + fileName)
                .contentType(MediaType.APPLICATION_OCTET_STREAM)
                .body(bos.toByteArray());
    }
}

@Operation(summary = "根据ID查询坏账计提")
@GetMapping("/{id}")
public Result<ErpArBadDebtVO> getById(@PathVariable("id") Long id) {
    ErpArBadDebt entity = erpArBadDebtService.getById(id);
    if (entity == null) {
        return Result.ok(null);
    }
    ErpArBadDebtVO vo = new ErpArBadDebtVO();
    BeanUtils.copyProperties(entity, vo);
    return Result.ok(vo);
}

@Operation(summary = "新增坏账计提")
@Log(title = "坏账计提", type = "INSERT")
@PostMapping
public Result<Void> add(@Valid @RequestBody ErpArBadDebtSaveDTO dto) {
    ErpArBadDebt entity = new ErpArBadDebt();
    BeanUtils.copyProperties(dto, entity);
    erpArBadDebtService.save(entity);
    return Result.ok();
}

@Operation(summary = "修改坏账计提")
@Log(title = "坏账计提", type = "UPDATE")
@PutMapping
public Result<Void> update(@Valid @RequestBody ErpArBadDebtSaveDTO dto) {
    ErpArBadDebt entity = new ErpArBadDebt();
    BeanUtils.copyProperties(dto, entity);
    erpArBadDebtService.updateById(entity);
    return Result.ok();
}

@Operation(summary = "删除坏账计提")
@Log(title = "坏账计提", type = "DELETE")
@DeleteMapping("/{id}")
public Result<Void> delete(@PathVariable("id") Long id) {
    erpArBadDebtService.removeById(id);
    return Result.ok();
}
    // <codegen-polish:options>
    @Operation(summary = "关联下拉选项（通用，按 refTable 远程搜索）")
    @GetMapping("/options")
    public Result<List<Map<String, Object>>> options(@RequestParam("refTable") String refTable,
                                                    @RequestParam(value = "label", required = false) String label,
                                                    @RequestParam(value = "keyword", required = false) String keyword) {
        if (refTable == null || !refTable.matches("[A-Za-z0-9_]+")) {
            throw new BusinessException(400, "非法关联表名");
        }
        String labelCol = label == null || !label.matches("[A-Za-z0-9_]+") ? "name" : label;
        String base = "SELECT id, " + labelCol + " AS label FROM " + refTable;
        String like = keyword == null || keyword.isBlank() ? null : "%" + keyword.trim() + "%";
        int limit = like == null ? 500 : 20;
        String sql = base + " WHERE deleted = 0" + (like == null ? "" : " AND " + labelCol + " LIKE ?")
                + " ORDER BY id DESC LIMIT " + limit;
        try {
            return Result.ok(like == null ? jdbcTemplate.queryForList(sql) : jdbcTemplate.queryForList(sql, like));
        } catch (Exception e) {
            String fallback = base + (like == null ? "" : " WHERE " + labelCol + " LIKE ?")
                    + " ORDER BY id DESC LIMIT " + limit;
            return Result.ok(like == null ? jdbcTemplate.queryForList(fallback) : jdbcTemplate.queryForList(fallback, like));
        }
    }
    // <gen:end key="controller-body">

    private static String cellText(Object value) {
        return value == null ? "" : String.valueOf(value);
    }

    private static double cellNum(Object value) {
        return value instanceof Number number ? number.doubleValue() : 0D;
    }

    private static String text(Row row, Integer col) {
        if (col == null || row == null) {
            return null;
        }
        String value = cellText(row.getCell(col)).trim();
        return value.isEmpty() ? null : value;
    }
    // ===== 以下为手写区：自定义接口写在这里，重新生成不会被覆盖 =====
}
