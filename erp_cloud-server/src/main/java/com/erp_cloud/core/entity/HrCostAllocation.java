package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 人力成本分摊（V1_2 人力资源重新设计模型 · E-薪资核算）
 * H2R→R2R 桥梁：按部门/科目归集人工成本，合计须等于批次应发 + 企业承担项目
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_cost_allocation")
public class HrCostAllocation {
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

    /** 薪资批次 */
    private Long payrollId;

    /** 承担部门（复用 org） */
    private Long orgId;

    /** 成本费用科目（复用 gl_account） */
    private Long glAccountId;

    /** 分摊金额 */
    private BigDecimal amount;

    /** 分摊依据：DIRECT/HEADCOUNT/RATIO */
    private String allocationBasis;

}
