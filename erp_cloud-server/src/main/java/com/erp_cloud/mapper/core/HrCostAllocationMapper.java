package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrCostAllocation;
import org.apache.ibatis.annotations.Mapper;

/**
 * 人力成本分摊 Mapper（对应表 `hr_cost_allocation`）
 */
@Mapper
public interface HrCostAllocationMapper extends BaseMapper<HrCostAllocation> {
}
