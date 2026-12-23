package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.WorkOrderItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 生产工单行 Mapper（对应表 `work_order_item`）
 */
@Mapper
public interface WorkOrderItemMapper extends BaseMapper<WorkOrderItem> {
}
