package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrTimeRequest;
import org.apache.ibatis.annotations.Mapper;

/**
 * 请假加班出差申请 Mapper（对应表 `hr_time_request`）
 */
@Mapper
public interface HrTimeRequestMapper extends BaseMapper<HrTimeRequest> {
}
