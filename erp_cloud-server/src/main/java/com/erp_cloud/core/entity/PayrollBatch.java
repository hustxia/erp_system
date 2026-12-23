package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资批次（10.8.2 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("payroll_batch")
public class PayrollBatch {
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

    /** 应发合计 */
    private BigDecimal totalGross;

    /** 扣款合计 */
    private BigDecimal totalDeduction;

    /** 实发合计 */
    private BigDecimal totalNet;

    /** 计薪人数 */
    private Integer employeeCount;

    /** 未计算/计算中/已计算/计算失败 */
    private Integer calculateStatus;

    /** 未发放/部分发放/已发放 */
    private Integer paymentStatus;

    /** 工资凭证 */
    private Long voucherId;

    /** 发放时间 */
    private LocalDateTime paidAt;

}
