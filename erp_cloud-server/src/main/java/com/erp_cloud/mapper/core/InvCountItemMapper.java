package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.InvCountItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 盘点明细 Mapper（对应表 `inv_count_item`）
 */
@Mapper
public interface InvCountItemMapper extends BaseMapper<InvCountItem> {
}
