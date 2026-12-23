package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrTrainingRecord;
import org.apache.ibatis.annotations.Mapper;

/**
 * 培训参训记录 Mapper（对应表 `hr_training_record`）
 */
@Mapper
public interface HrTrainingRecordMapper extends BaseMapper<HrTrainingRecord> {
}
