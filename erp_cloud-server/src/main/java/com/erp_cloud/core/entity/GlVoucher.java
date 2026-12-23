package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 会计凭证头（10.7.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("gl_voucher")
public class GlVoucher {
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

    /** 凭证类型 */
    private Long voucherTypeId;

    /** 凭证号 */
    private String voucherNo;

    /** 会计日期 */
    private LocalDate accountingDate;

    /** 会计期间 */
    private Long periodId;

    /** 手工/采购/销售/库存/薪资/固定资产 */
    private String sourceType;

    /** 来源单据 */
    private Long sourceId;

    /** 凭证币种 */
    private String currencyCode;

    /** 借方合计 */
    private BigDecimal totalDebit;

    /** 贷方合计 */
    private BigDecimal totalCredit;

    /** 本位币借方合计 */
    private BigDecimal localTotalDebit;

    /** 本位币贷方合计 */
    private BigDecimal localTotalCredit;

    /** 单据状态 */
    private Integer docStatus;

    /** 审批状态 */
    private Integer approvalStatus;

    /** 过账状态 */
    private Integer postStatus;

    /** 制单人 */
    private Long preparedBy;

    /** 审核人 */
    private Long approvedBy;

    /** 审核时间 */
    private LocalDateTime approvedAt;

    /** 记账人 */
    private Long postedBy;

    /** 记账时间 */
    private LocalDateTime postedAt;

    /** 被红冲凭证 */
    private Long reversedVoucherId;

    /** 红冲凭证 */
    private Long reversalVoucherId;

}
