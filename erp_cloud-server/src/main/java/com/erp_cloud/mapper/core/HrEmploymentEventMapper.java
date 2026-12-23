package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrEmploymentEvent;
import org.apache.ibatis.annotations.Mapper;

/**
 * 人事异动流水 Mapper（对应表 `hr_employment_event`）
 */
@Mapper
public interface HrEmploymentEventMapper extends BaseMapper<HrEmploymentEvent> {
}
