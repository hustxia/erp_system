package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 个税累计预扣（V1_2 人力资源重新设计模型 · E-薪资核算）
 * 累计预扣法口径独立建模，本期税额同步写入 hr_payroll_entry 的 TAX 项目，避免重复存两处数
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_tax_withholding")
public class HrTaxWithholding {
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

    /** 员工 */
    private Long employeeId;

    /** 累计收入额 */
    private BigDecimal cumulativeIncome;

    /** 累计扣除额 */
    private BigDecimal cumulativeDeduction;

    /** 累计已预扣税额 */
    private BigDecimal cumulativeTaxPaid;

    /** 本期应预扣税额 */
    private BigDecimal currentTax;

    /** 申报属期 YYYY-MM */
    private String taxPeriod;

}
