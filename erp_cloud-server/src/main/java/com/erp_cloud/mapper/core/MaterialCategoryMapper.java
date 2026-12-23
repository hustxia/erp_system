package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.MaterialCategory;
import org.apache.ibatis.annotations.Mapper;

/**
 * 物料分类 Mapper（对应表 `material_category`）
 */
@Mapper
public interface MaterialCategoryMapper extends BaseMapper<MaterialCategory> {
}
