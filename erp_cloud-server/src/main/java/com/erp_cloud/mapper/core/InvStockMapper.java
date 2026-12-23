package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.InvStock;
import org.apache.ibatis.annotations.Mapper;

/**
 * 库存余额 Mapper（对应表 `inv_stock`）
 */
@Mapper
public interface InvStockMapper extends BaseMapper<InvStock> {
}
