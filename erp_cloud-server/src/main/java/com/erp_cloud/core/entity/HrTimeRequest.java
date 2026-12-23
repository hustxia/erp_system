package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 请假加班出差申请（V1_2 人力资源重新设计模型 · D-考勤与银行）
 * 请假/加班/出差统一申请模型，通过 request_type + salary_item_id 保持计薪语义差异，替代 3 张同构表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_time_request")
public class HrTimeRequest {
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

    /** 申请类型字典：LEAVE/OVERTIME/TRIP */
    private String requestType;

    /** 开始时间 */
    private LocalDateTime startAt;

    /** 结束时间 */
    private LocalDateTime endAt;

    /** 时长(小时) */
    private BigDecimal durationHours;

    /** 事由字典 */
    private String reasonCode;

    /** 映射计薪项目（加班费/事假扣款等） */
    private Long salaryItemId;

    /** 审批状态 0草稿/1待审/2通过/3驳回 */
    private Integer approveStatus;

    /** 审批人 */
    private Long approverId;

    /** 审批时间 */
    private LocalDateTime approvedAt;

}
