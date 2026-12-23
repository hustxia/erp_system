package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * BOM 头（10.6.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("bom")
public class Bom {
    /** 统一雪花 ID，应用生成 */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    private Long id;

    /** 所属公司 */
    private Long companyId;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 更新时间 */
    private LocalDateTime updatedAt;

    /** 创建人用户 ID */
    private Long createdBy;

    /** 最后更新人 */
    private Long updatedBy;

    /** 乐观锁版本 */
    private Long rowVersion;

    /** BOM 编号 */
    private String bomNo;

    /** 父项物料 */
    private Long materialId;

    /** BOM 版本 */
    private String bomVersion;

    /** 基准用量，必须大于 0 */
    private BigDecimal baseQty;

    /** 基准单位 */
    private Long baseUomId;

    /** 生效日期 */
    private LocalDate effectiveDate;

    /** 失效日期 */
    private LocalDate expireDate;

    /** 草稿/已审核/已停用 */
    private Integer status;

    /** 审核人 */
    private Long approvedBy;

    /** 审核时间 */
    private LocalDateTime approvedAt;

}
