package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlVoucherItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 会计凭证分录 Mapper（对应表 `gl_voucher_item`）
 */
@Mapper
public interface GlVoucherItemMapper extends BaseMapper<GlVoucherItem> {
}
