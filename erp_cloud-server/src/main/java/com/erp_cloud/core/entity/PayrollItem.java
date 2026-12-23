package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资明细（10.8.3 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("payroll_item")
public class PayrollItem {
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

    /** 基本工资 */
    private BigDecimal baseSalary;

    /** 绩效工资 */
    private BigDecimal performanceSalary;

    /** 加班费 */
    private BigDecimal overtimePay;

    /** 奖金 */
    private BigDecimal bonus;

    /** 津贴 */
    private BigDecimal allowance;

    /** 应发合计 */
    private BigDecimal grossPay;

    /** 个人社保 */
    private BigDecimal socialInsurance;

    /** 个人公积金 */
    private BigDecimal housingFund;

    /** 个人所得税 */
    private BigDecimal incomeTax;

    /** 其他扣款 */
    private BigDecimal otherDeduction;

    /** 扣款合计 */
    private BigDecimal totalDeduction;

    /** 实发工资 */
    private BigDecimal netPay;

    /** 未发放/已发放/发放失败 */
    private Integer paymentStatus;

}
