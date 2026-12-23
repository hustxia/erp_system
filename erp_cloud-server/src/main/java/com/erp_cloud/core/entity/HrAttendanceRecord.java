package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 考勤日结果（V1_2 人力资源重新设计模型 · D-考勤与银行）
 * 一人一日唯一，避免考勤汇总表与明细表双份冗余
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_attendance_record")
public class HrAttendanceRecord {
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

    /** 考勤日期 */
    private LocalDate workDate;

    /** 班次 */
    private Long shiftId;

    /** 首次签到时间 */
    private LocalDateTime checkIn;

    /** 末次签退时间 */
    private LocalDateTime checkOut;

    /** 实际工作分钟数 */
    private Integer workedMinutes;

    /** 异常字典：LATE/EARLY/ABSENT/LEAVE/OVERTIME */
    private String exceptionCode;

    /** 来源设备编号 */
    private String sourceDeviceId;

}
