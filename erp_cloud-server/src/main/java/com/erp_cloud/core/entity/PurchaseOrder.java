package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 采购订单头（10.3.3 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_order")
public class PurchaseOrder {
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

    /** 订单编号 */
    private String orderNo;

    /** 订单日期 */
    private LocalDate orderDate;

    /** 供应商 */
    private Long supplierId;

    /** 采购组织 */
    private Long orgId;

    /** 采购员 */
    private Long buyerId;

    /** 原币 */
    private String currencyCode;

    /** 记账汇率 */
    private BigDecimal exchangeRate;

    /** 数量合计 */
    private BigDecimal totalQty;

    /** 未税金额 */
    private BigDecimal netAmount;

    /** 税额 */
    private BigDecimal taxAmount;

    /** 含税金额 */
    private BigDecimal grossAmount;

    /** 本位币未税金额 */
    private BigDecimal localNetAmount;

    /** 本位币税额 */
    private BigDecimal localTaxAmount;

    /** 本位币含税金额 */
    private BigDecimal localGrossAmount;

    /** 约定交付日期 */
    private LocalDate deliveryDate;

    /** 账期 */
    private Integer paymentTermDays;

    /** 单据状态 */
    private Integer docStatus;

    /** 审批状态 */
    private Integer approvalStatus;

    /** 审批人 */
    private Long approvedBy;

    /** 审批时间 */
    private LocalDateTime approvedAt;

}
