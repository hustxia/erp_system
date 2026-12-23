package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import java.time.LocalTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 班次（V1_2 人力资源重新设计模型 · D-考勤与银行）
 * 班次配置独立，考勤日结果仅引用 shift_id
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_shift")
public class HrShift {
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

    /** 班次编码 */
    private String shiftCode;

    /** 班次名称 */
    private String shiftName;

    /** 上班时间 */
    private LocalTime startTime;

    /** 下班时间 */
    private LocalTime endTime;

    /** 标准工作分钟数 */
    private Integer workMinutes;

    /** 弹性分钟数 */
    private Integer flexMinutes;

}
