package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.SalesDelivery;
import org.apache.ibatis.annotations.Mapper;

/**
 * 发货单头 Mapper（对应表 `sales_delivery`）
 */
@Mapper
public interface SalesDeliveryMapper extends BaseMapper<SalesDelivery> {
}
