package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 会计科目（10.2.14 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("gl_account")
public class GlAccount {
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

    /** 科目编码 */
    private String accountCode;

    /** 科目名称 */
    private String accountName;

    /** 上级科目 */
    private Long parentAccountId;

    /** 资产/负债/权益/收入/费用 */
    private Integer accountType;

    /** 借方/贷方 */
    private Integer balanceDirection;

    /** 是否允许记账 */
    private Integer isPostable;

    /** 外币核算币种 */
    private String currencyCode;

    /** 辅助核算位掩码：客户/供应商/部门/成本中心等 */
    private Long auxRuleMask;

    /** 主数据状态 */
    private Integer status;

}
