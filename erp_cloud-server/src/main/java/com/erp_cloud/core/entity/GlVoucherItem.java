package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 会计凭证分录（10.7.2 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("gl_voucher_item")
public class GlVoucherItem {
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

    /** 凭证 */
    private Long voucherId;

    /** 行号 */
    private Integer lineNo;

    /** 会计科目 */
    private Long accountId;

    /** 摘要 */
    private String summary;

    /** 原币 */
    private String currencyCode;

    /** 原币借方金额 */
    private BigDecimal debitAmount;

    /** 原币贷方金额 */
    private BigDecimal creditAmount;

    /** 汇率 */
    private BigDecimal exchangeRate;

    /** 本位币借方金额 */
    private BigDecimal localDebitAmount;

    /** 本位币贷方金额 */
    private BigDecimal localCreditAmount;

    /** 数量核算 */
    private BigDecimal quantity;

    /** 结算号 */
    private String settlementNo;

    /** 到期日 */
    private LocalDate dueDate;

}
