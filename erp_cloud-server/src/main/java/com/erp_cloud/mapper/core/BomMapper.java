package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Bom;
import org.apache.ibatis.annotations.Mapper;

/**
 * BOM 头 Mapper（对应表 `bom`）
 */
@Mapper
public interface BomMapper extends BaseMapper<Bom> {
}
