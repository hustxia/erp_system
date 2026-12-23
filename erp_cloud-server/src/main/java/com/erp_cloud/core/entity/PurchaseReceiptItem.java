package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 收货明细（10.3.6 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_receipt_item")
public class PurchaseReceiptItem {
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

    /** 收货单 */
    private Long receiptId;

    /** 行号 */
    private Integer lineNo;

    /** 采购订单行 */
    private Long orderItemId;

    /** 物料 */
    private Long materialId;

    /** 收货库位 */
    private Long locationId;

    /** 实收数量 */
    private BigDecimal qty;

    /** 单位 */
    private Long uomId;

    /** 批次 */
    private String batchNo;

    /** 生产日期 */
    private LocalDate productionDate;

    /** 有效期 */
    private LocalDate expiryDate;

    /** 库存状态 */
    private Integer stockStatus;

    /** 质检结论 */
    private Integer qualityResult;

}
