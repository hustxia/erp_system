package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.InvCount;
import org.apache.ibatis.annotations.Mapper;

/**
 * 盘点单头 Mapper（对应表 `inv_count`）
 */
@Mapper
public interface InvCountMapper extends BaseMapper<InvCount> {
}
