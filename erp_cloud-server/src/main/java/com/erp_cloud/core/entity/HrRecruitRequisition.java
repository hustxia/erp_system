package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 招聘需求（V1_2 人力资源重新设计模型 · F-人才发展）
 * 编制与岗位引用主数据，不复制岗位名称
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_recruit_requisition")
public class HrRecruitRequisition {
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

    /** 用人部门（复用 org） */
    private Long orgId;

    /** 招聘岗位 */
    private Long positionId;

    /** 需求人数 */
    private Integer headcount;

    /** 开放日期 */
    private LocalDate openDate;

    /** 关闭日期 */
    private LocalDate closeDate;

    /** 状态 1开放/2暂停/3关闭 */
    private Integer requisitionStatus;

}
