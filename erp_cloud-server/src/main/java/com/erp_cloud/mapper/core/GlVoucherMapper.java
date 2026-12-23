package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlVoucher;
import org.apache.ibatis.annotations.Mapper;

/**
 * 会计凭证头 Mapper（对应表 `gl_voucher`）
 */
@Mapper
public interface GlVoucherMapper extends BaseMapper<GlVoucher> {
}
