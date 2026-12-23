package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 员工薪资汇总（V1_2 人力资源重新设计模型 · E-薪资核算）
 * 由 payroll_entry 按项目类别汇总生成，可逐人逐项反查，对外发放/成本归集基于此表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_payroll_summary")
public class HrPayrollSummary {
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

    /** 应发合计 */
    private BigDecimal grossAmount;

    /** 扣款合计 */
    private BigDecimal deductionAmount;

    /** 实发工资 */
    private BigDecimal netAmount;

    /** 个人所得税 */
    private BigDecimal taxAmount;

    /** 发放状态 0未发放/1已发放/2发放失败 */
    private Integer paymentStatus;

}
