package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArOffset;
import org.apache.ibatis.annotations.Mapper;

/**
 * 应收红冲/预收款抵账 Mapper（对应表 `ar_offset`）
 */
@Mapper
public interface ArOffsetMapper extends BaseMapper<ArOffset> {
}
