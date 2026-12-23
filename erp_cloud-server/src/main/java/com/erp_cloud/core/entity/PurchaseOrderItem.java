package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 采购订单明细（10.3.4 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_order_item")
public class PurchaseOrderItem {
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

    /** 采购订单 */
    private Long orderId;

    /** 行号 */
    private Integer lineNo;

    /** 来源申请行 */
    private Long requestItemId;

    /** 物料 */
    private Long materialId;

    /** 订单数量 */
    private BigDecimal qty;

    /** 单位 */
    private Long uomId;

    /** 未税单价 */
    private BigDecimal unitPrice;

    /** 税率 */
    private BigDecimal taxRate;

    /** 未税金额 */
    private BigDecimal netAmount;

    /** 税额 */
    private BigDecimal taxAmount;

    /** 含税金额 */
    private BigDecimal grossAmount;

    /** 行交付日期 */
    private LocalDate deliveryDate;

    /** 默认收货仓库 */
    private Long warehouseId;

    /** 累计收货数量 */
    private BigDecimal receivedQty;

    /** 累计退货数量 */
    private BigDecimal returnedQty;

    /** 累计开票数量 */
    private BigDecimal invoicedQty;

    /** 累计结算数量 */
    private BigDecimal settledQty;

}
