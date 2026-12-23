package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.SalesOrder;
import org.apache.ibatis.annotations.Mapper;

/**
 * 销售订单头 Mapper（对应表 `sales_order`）
 */
@Mapper
public interface SalesOrderMapper extends BaseMapper<SalesOrder> {
}
