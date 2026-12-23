package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 销售订单头（10.4.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("sales_order")
public class SalesOrder {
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

    /** 客户 */
    private Long customerId;

    /** 销售组织 */
    private Long salesOrgId;

    /** 销售员 */
    private Long salespersonId;

    /** 原币 */
    private String currencyCode;

    /** 汇率 */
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

    /** 要求交货日期 */
    private LocalDate requestedDeliveryDate;

    /** 收货地址 */
    private Long shipToAddressId;

    /** 信用检查状态 */
    private Integer creditCheckStatus;

    /** 单据状态 */
    private Integer docStatus;

    /** 审批状态 */
    private Integer approvalStatus;

}
