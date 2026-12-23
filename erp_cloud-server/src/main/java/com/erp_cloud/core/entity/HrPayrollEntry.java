package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资项目明细行（V1_2 人力资源重新设计模型 · E-薪资核算）
 * 项目化明细表：支持任意薪资项目与来源追溯；唯一约束天然防重复计薪
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_payroll_entry")
public class HrPayrollEntry {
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

    /** 薪资项目（定义于 hr_salary_item） */
    private Long salaryItemId;

    /** 金额 */
    private BigDecimal amount;

    /** 计薪数量(小时/天/次) */
    private BigDecimal quantity;

    /** 计薪单价 */
    private BigDecimal unitRate;

    /** 来源单据类型：STANDARD/ATTENDANCE/TIME_REQUEST/BONUS/TAX */
    private String sourceRefType;

    /** 来源单据 ID */
    private Long sourceRefId;

    /** 幂等防重键 */
    private String idempotencyKey;

}
