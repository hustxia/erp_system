package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Material;
import org.apache.ibatis.annotations.Mapper;

/**
 * 物料 Mapper（对应表 `material`）
 */
@Mapper
public interface MaterialMapper extends BaseMapper<Material> {
}
