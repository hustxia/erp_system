package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Uom;
import org.apache.ibatis.annotations.Mapper;

/**
 * 计量单位 Mapper（对应表 `uom`）
 */
@Mapper
public interface UomMapper extends BaseMapper<Uom> {
}
