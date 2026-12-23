package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApOffsetItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 应付核销明细 Mapper（对应表 `ap_offset_item`）
 */
@Mapper
public interface ApOffsetItemMapper extends BaseMapper<ApOffsetItem> {
}
