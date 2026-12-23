package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlPeriod;
import org.apache.ibatis.annotations.Mapper;

/**
 * 会计期间 Mapper（对应表 `gl_period`）
 */
@Mapper
public interface GlPeriodMapper extends BaseMapper<GlPeriod> {
}
