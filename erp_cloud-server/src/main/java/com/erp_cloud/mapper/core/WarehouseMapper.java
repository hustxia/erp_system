package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Warehouse;
import org.apache.ibatis.annotations.Mapper;

/**
 * 仓库 Mapper（对应表 `warehouse`）
 */
@Mapper
public interface WarehouseMapper extends BaseMapper<Warehouse> {
}
