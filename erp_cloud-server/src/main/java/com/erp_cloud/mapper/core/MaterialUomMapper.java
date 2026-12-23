package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.MaterialUom;
import org.apache.ibatis.annotations.Mapper;

/**
 * 物料单位关系 Mapper（对应表 `material_uom`）
 */
@Mapper
public interface MaterialUomMapper extends BaseMapper<MaterialUom> {
}
