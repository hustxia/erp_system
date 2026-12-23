package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 候选人（V1_2 人力资源重新设计模型 · F-人才发展）
 * 面试/录用阶段流转通过 stage_code 字典表达，不再拆成 interview/offer 等模板表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_candidate")
public class HrCandidate {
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

    /** 招聘需求 */
    private Long requisitionId;

    /** 自然人（复用 hr_person） */
    private Long personId;

    /** 来源渠道字典 */
    private String channelCode;

    /** 当前阶段字典：APPLIED/SCREEN/INTERVIEW/OFFER/HIRED/REJECTED */
    private String stageCode;

    /** 投递时间 */
    private LocalDateTime appliedAt;

    /** 录用后员工 ID */
    private Long hiredEmployeeId;

}
