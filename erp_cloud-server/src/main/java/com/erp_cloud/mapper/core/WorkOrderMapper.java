package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.WorkOrder;
import org.apache.ibatis.annotations.Mapper;

/**
 * 生产工单 Mapper（对应表 `work_order`）
 */
@Mapper
public interface WorkOrderMapper extends BaseMapper<WorkOrder> {
}
