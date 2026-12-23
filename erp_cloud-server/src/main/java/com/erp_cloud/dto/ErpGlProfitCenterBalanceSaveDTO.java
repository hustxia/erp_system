package com.erp_cloud.dto;

import java.math.BigDecimal;
import java.time.LocalDate;

import jakarta.validation.constraints.Size;

import lombok.Data;

import java.io.Serial;
import java.io.Serializable;

/**
 * 利润中心余额保存 DTO（新增/修改）
 */
@Data
public class ErpGlProfitCenterBalanceSaveDTO implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    // <gen:begin key="dto-fields">
    /**
     * 主键，新增时为空
     */
    private Long id;

    private Long accountId;
    @Size(max = 16, message = "统计期间长度不能超过16")
    private String statPeriod;
    private LocalDate bizDate;
    private BigDecimal qty;
    private BigDecimal amount;
    private BigDecimal balance;
    private Integer bizStatus;
    @Size(max = 32, message = "科目编码长度不能超过32")
    private String accountCode;
    private Integer sort;
    private Integer status;
    @Size(max = 512, message = "备注长度不能超过512")
    private String remark;
    private Long ownerId;
    private Integer priority;
    @Size(max = 64, message = "来源长度不能超过64")
    private String source;
    @Size(max = 32, message = "版本长度不能超过32")
    private String version;
    private LocalDate effectiveDate;
    private LocalDate expireDate;
    private Integer attachmentCount;
    // <gen:end key="dto-fields">
    // ===== 以下为手写区：写在 gen:end 之后的内容，重新生成不会被覆盖 =====
}
