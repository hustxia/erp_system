package com.erp_cloud.dto;

import java.time.LocalDate;

import jakarta.validation.constraints.Size;

import lombok.Data;

import java.io.Serial;
import java.io.Serializable;

/**
 * 合作分成保存 DTO（新增/修改）
 */
@Data
public class ErpPartnerShareSaveDTO implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    // <gen:begin key="dto-fields">
    /**
     * 主键，新增时为空
     */
    private Long id;

    private Long customerId;
    private Long refId;
    @Size(max = 32, message = "关联类型长度不能超过32")
    private String refType;
    private Integer sortNo;
    private Integer isEnabled;
    @Size(max = 64, message = "往来单位编码长度不能超过64")
    private String partnerNo;
    @Size(max = 128, message = "往来单位名称长度不能超过128")
    private String partnerName;
    @Size(max = 64, message = "统一社会信用代码长度不能超过64")
    private String creditCode;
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
