package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.BomItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * BOM 明细 Mapper（对应表 `bom_item`）
 */
@Mapper
public interface BomItemMapper extends BaseMapper<BomItem> {
}
