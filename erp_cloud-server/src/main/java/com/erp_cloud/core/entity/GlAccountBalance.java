package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 科目余额（10.7.4 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("gl_account_balance")
public class GlAccountBalance {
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

    /** 账套 */
    private Long bookId;

    /** 期间 */
    private Long periodId;

    /** 科目 */
    private Long accountId;

    /** 币种 */
    private String currencyCode;

    /** 期初借方 */
    private BigDecimal beginDebit;

    /** 期初贷方 */
    private BigDecimal beginCredit;

    /** 本期借方 */
    private BigDecimal periodDebit;

    /** 本期贷方 */
    private BigDecimal periodCredit;

    /** 期末借方 */
    private BigDecimal endDebit;

    /** 期末贷方 */
    private BigDecimal endCredit;

}
