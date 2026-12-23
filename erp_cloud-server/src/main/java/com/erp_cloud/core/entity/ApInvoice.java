package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 采购发票/应付单（10.3.7 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("ap_invoice")
public class ApInvoice {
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

    /** 发票号 */
    private String invoiceNo;

    /** 专票/普票/红字/电子票 */
    private Integer invoiceType;

    /** 供应商 */
    private Long supplierId;

    /** 开票日期 */
    private LocalDate invoiceDate;

    /** 到期日 */
    private LocalDate dueDate;

    /** 原币 */
    private String currencyCode;

    /** 汇率 */
    private BigDecimal exchangeRate;

    /** 未税金额 */
    private BigDecimal netAmount;

    /** 税额 */
    private BigDecimal taxAmount;

    /** 价税合计 */
    private BigDecimal grossAmount;

    /** 本位币价税合计 */
    private BigDecimal localGrossAmount;

    /** 累计核销金额 */
    private BigDecimal settledAmount;

    /** 未核销金额 */
    private BigDecimal unsettledAmount;

    /** 应付过账状态 */
    private Integer postStatus;

}
