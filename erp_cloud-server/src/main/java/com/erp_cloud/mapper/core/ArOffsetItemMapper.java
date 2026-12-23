package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArOffsetItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 应收核销明细 Mapper（对应表 `ar_offset_item`）
 */
@Mapper
public interface ArOffsetItemMapper extends BaseMapper<ArOffsetItem> {
}
