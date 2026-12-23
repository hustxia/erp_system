package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 培训参训记录（V1_2 人力资源重新设计模型 · F-人才发展）
 * 培训计划与参训事实合并，避免 plan / record 两张同构表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_training_record")
public class HrTrainingRecord {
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

    /** 课程编码 */
    private String courseCode;

    /** 课程名称 */
    private String courseName;

    /** 培训日期 */
    private LocalDate trainDate;

    /** 培训学时 */
    private BigDecimal trainingHours;

    /** 考核成绩 */
    private BigDecimal score;

    /** 结果字典：PASS/FAIL/EXEMPT */
    private String resultCode;

}
