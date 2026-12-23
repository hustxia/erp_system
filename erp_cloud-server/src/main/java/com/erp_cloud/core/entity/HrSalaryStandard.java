package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资标准版本（V1_2 人力资源重新设计模型 · C-雇佣生命周期）
 * 按生效日期版本化，员工当前薪资取最新生效版本，历史调薪可追溯
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_salary_standard")
public class HrSalaryStandard {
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

    /** 员工 */
    private Long employeeId;

    /** 生效日期 */
    private LocalDate effectiveDate;

    /** 基本工资 */
    private BigDecimal baseAmount;

    /** 币种（复用 currency） */
    private Long currencyId;

    /** 计薪周期字典：MONTHLY/HOURLY */
    private String payFrequency;

    /** 审批状态 0草稿/1待审/2生效/3驳回 */
    private Integer approveStatus;

}
