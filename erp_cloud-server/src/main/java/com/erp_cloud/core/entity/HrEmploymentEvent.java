package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 人事异动流水（V1_2 人力资源重新设计模型 · C-雇佣生命周期）
 * 统一入职/转正/调岗/晋升/调薪/奖惩/离职 7 类业务，替代 5 张 18 列模板表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_employment_event")
public class HrEmploymentEvent {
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

    /** 异动类型字典：ONBOARD/REGULAR/TRANSFER/PROMOTE/SALARY_CHANGE/REWARD/DISCIPLINE/OFFBOARD */
    private String eventType;

    /** 生效日期 */
    private LocalDate effectiveDate;

    /** 原组织部门 */
    private Long fromOrgId;

    /** 新组织部门 */
    private Long toOrgId;

    /** 原岗位 */
    private Long fromPositionId;

    /** 新岗位 */
    private Long toPositionId;

    /** 原职级 */
    private Long fromGradeId;

    /** 新职级 */
    private Long toGradeId;

    /** 原因字典 */
    private String reasonCode;

    /** 审批状态 0草稿/1待审/2通过/3驳回 */
    private Integer approveStatus;

    /** 审批人 */
    private Long approvedBy;

    /** 幂等防重键 */
    private String idempotencyKey;

}
