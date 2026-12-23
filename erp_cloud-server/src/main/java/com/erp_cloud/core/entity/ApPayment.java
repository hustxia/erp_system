package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 付款单（10.3.9 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("ap_payment")
public class ApPayment {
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

    /** 付款单号 */
    private String paymentNo;

    /** 付款日期 */
    private LocalDate paymentDate;

    /** 供应商 */
    private Long supplierId;

    /** 付款银行账户 */
    private Long bankAccountId;

    /** 币种 */
    private String currencyCode;

    /** 付款金额 */
    private BigDecimal paymentAmount;

    /** 本位币金额 */
    private BigDecimal localPaymentAmount;

    /** 银行/现金/票据 */
    private Integer paymentMethod;

    /** 资金过账状态 */
    private Integer postStatus;

}
