package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrAttendanceRecord;
import org.apache.ibatis.annotations.Mapper;

/**
 * 考勤日结果 Mapper（对应表 `hr_attendance_record`）
 */
@Mapper
public interface HrAttendanceRecordMapper extends BaseMapper<HrAttendanceRecord> {
}
