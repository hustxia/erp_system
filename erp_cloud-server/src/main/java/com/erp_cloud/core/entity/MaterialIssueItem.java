package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 生产领退料明细（10.6.7 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("material_issue_item")
public class MaterialIssueItem {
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

    /** 领料单 */
    private Long issueId;

    /** 行号 */
    private Integer lineNo;

    /** BOM 行 */
    private Long bomItemId;

    /** 物料 */
    private Long materialId;

    /** 发料库位 */
    private Long locationId;

    /** 批次 */
    private String batchNo;

    /** 数量，退料通过方向字段表达 */
    private BigDecimal qty;

    /** 单位 */
    private Long uomId;

    /** 1 领料、2 退料 */
    private Integer direction;

}
