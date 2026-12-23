package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 收款单（10.4.7 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("ar_receipt")
public class ArReceipt {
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

    /** 收款单号 */
    private String receiptNo;

    /** 收款日期 */
    private LocalDate receiptDate;

    /** 客户 */
    private Long customerId;

    /** 收款银行账户 */
    private Long bankAccountId;

    /** 币种 */
    private String currencyCode;

    /** 收款金额 */
    private BigDecimal receiptAmount;

    /** 本位币金额 */
    private BigDecimal localReceiptAmount;

    /** 银行/现金/票据 */
    private Integer paymentMethod;

    /** 资金过账状态 */
    private Integer postStatus;

}
