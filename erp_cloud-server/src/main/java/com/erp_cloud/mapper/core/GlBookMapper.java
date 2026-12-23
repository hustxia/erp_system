package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlBook;
import org.apache.ibatis.annotations.Mapper;

/**
 * 账套 Mapper（对应表 `gl_book`）
 */
@Mapper
public interface GlBookMapper extends BaseMapper<GlBook> {
}
