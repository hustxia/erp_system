package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 员工（10.8.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("employee")
public class Employee {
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

    /** 工号 */
    private String employeeNo;

    /** 姓名 */
    private String employeeName;

    /** 部门 */
    private Long deptId;

    /** 岗位 */
    private Long positionId;

    /** 入职日期 */
    private LocalDate hireDate;

    /** 试用/在职/停薪留职/离职 */
    private Integer employmentStatus;

    /** 基本工资 */
    private BigDecimal baseSalary;

    /** 工资卡银行账户 */
    private Long bankAccountId;

    /** 证件号摘要，敏感信息加密存储 */
    private String idNumberHash;

    /** 主数据状态 */
    private Integer status;

}
