package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.SalesDeliveryItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 发货明细 Mapper（对应表 `sales_delivery_item`）
 */
@Mapper
public interface SalesDeliveryItemMapper extends BaseMapper<SalesDeliveryItem> {
}
