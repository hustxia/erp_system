package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 采购申请明细（10.3.2 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_request_item")
public class PurchaseRequestItem {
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

    /** 申请单 */
    private Long requestId;

    /** 行号 */
    private Integer lineNo;

    /** 物料 */
    private Long materialId;

    /** 申请数量，大于 0 */
    private BigDecimal qty;

    /** 单位 */
    private Long uomId;

    /** 行需求日期 */
    private LocalDate requiredDate;

    /** 预估单价 */
    private BigDecimal estimatedUnitPrice;

    /** 预估金额 */
    private BigDecimal estimatedAmount;

    /** 已下单数量 */
    private BigDecimal orderedQty;

    /** MRP/手工/项目 */
    private String demandSourceType;

    /** 需求来源 */
    private Long demandSourceId;

}
