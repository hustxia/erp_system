package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 绩效考核（V1_2 人力资源重新设计模型 · F-人才发展）
 * 考核结果与薪资项目通过 hr_salary_item.calc_rule 关联，无需复制薪资明细列
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_performance_review")
public class HrPerformanceReview {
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

    /** 考核周期编码，如 2026Q4 */
    private String cycleCode;

    /** 考核年度 */
    private Integer periodYear;

    /** 考核期次 1～4 季度或 1～12 月 */
    private Integer periodNo;

    /** 综合得分 */
    private BigDecimal score;

    /** 等级字典：S/A/B/C/D */
    private String gradeCode;

    /** 考核人 */
    private Long reviewerId;

    /** 确认时间 */
    private LocalDateTime confirmedAt;

}
