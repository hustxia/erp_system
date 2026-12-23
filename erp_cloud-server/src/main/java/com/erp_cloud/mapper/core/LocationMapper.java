package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Location;
import org.apache.ibatis.annotations.Mapper;

/**
 * 库位 Mapper（对应表 `location`）
 */
@Mapper
public interface LocationMapper extends BaseMapper<Location> {
}
