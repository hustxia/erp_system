package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资批次（V1_2 人力资源重新设计模型 · E-薪资核算）
 * 期间、凭证复用总账主数据；批次合计与项目明细、员工汇总三方勾稽
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_payroll_batch")
public class HrPayrollBatch {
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

    /** 薪资批次号 */
    private String payrollNo;

    /** 薪资年度 */
    private Integer periodYear;

    /** 薪资月份 1～12 */
    private Integer periodMonth;

    /** 关联会计期间（复用 gl_period） */
    private Long periodId;

    /** 计算状态 0未计算/1计算中/2已计算/3失败 */
    private Integer calcStatus;

    /** 发放状态 0未发放/1部分发放/2已发放 */
    private Integer payStatus;

    /** 计薪人数 */
    private Integer employeeCount;

    /** 应发合计 */
    private BigDecimal totalGross;

    /** 扣款合计 */
    private BigDecimal totalDeduction;

    /** 实发合计 */
    private BigDecimal totalNet;

    /** 工资凭证（复用 gl_voucher） */
    private Long voucherId;

    /** 发放时间 */
    private LocalDateTime paidAt;

}
