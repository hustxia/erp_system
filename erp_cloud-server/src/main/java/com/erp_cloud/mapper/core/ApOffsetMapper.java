package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApOffset;
import org.apache.ibatis.annotations.Mapper;

/**
 * 应付红冲/预付款抵账 Mapper（对应表 `ap_offset`）
 */
@Mapper
public interface ApOffsetMapper extends BaseMapper<ApOffset> {
}
