package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrShift;
import org.apache.ibatis.annotations.Mapper;

/**
 * 班次 Mapper（对应表 `hr_shift`）
 */
@Mapper
public interface HrShiftMapper extends BaseMapper<HrShift> {
}
