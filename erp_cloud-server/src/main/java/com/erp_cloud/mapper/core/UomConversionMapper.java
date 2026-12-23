package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.UomConversion;
import org.apache.ibatis.annotations.Mapper;

/**
 * 单位换算 Mapper（对应表 `uom_conversion`）
 */
@Mapper
public interface UomConversionMapper extends BaseMapper<UomConversion> {
}
