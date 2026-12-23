package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 员工雇佣关系（V1_2 人力资源重新设计模型 · A-身份与组织）
 * 不存姓名/部门名/岗位名/基本工资/银行卡：分别由 person、org、position、salary_standard、bank_account 单一真源提供
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_employee")
public class HrEmployee {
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

    /** 自然人 */
    private Long personId;

    /** 当前组织部门（复用 org） */
    private Long orgId;

    /** 当前岗位 */
    private Long positionId;

    /** 工号 */
    private String employeeNo;

    /** 入职日期 */
    private LocalDate hireDate;

    /** 雇佣状态 1试用/2在职/3停薪留职/4离职 */
    private Integer employmentStatus;

    /** 试用期结束日期 */
    private LocalDate probationEndDate;

    /** 主数据状态 1有效/0停用 */
    private Integer status;

}
