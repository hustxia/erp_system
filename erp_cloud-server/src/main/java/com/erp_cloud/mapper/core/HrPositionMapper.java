package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPosition;
import org.apache.ibatis.annotations.Mapper;

/**
 * 岗位 Mapper（对应表 `hr_position`）
 */
@Mapper
public interface HrPositionMapper extends BaseMapper<HrPosition> {
}
