package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 职级（V1_2 人力资源重新设计模型 · A-身份与组织）
 * 职级带宽单独维护，岗位仅引用职级 ID
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_job_grade")
public class HrJobGrade {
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

    /** 职级编码 */
    private String gradeCode;

    /** 职级名称 */
    private String gradeName;

    /** 职级序号，越大越高 */
    private Integer gradeOrder;

    /** 带宽下限 */
    private BigDecimal salaryMin;

    /** 带宽上限 */
    private BigDecimal salaryMax;

    /** 币种（复用 currency） */
    private Long currencyId;

}
