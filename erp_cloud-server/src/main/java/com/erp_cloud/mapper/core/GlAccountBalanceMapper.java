package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlAccountBalance;
import org.apache.ibatis.annotations.Mapper;

/**
 * 科目余额 Mapper（对应表 `gl_account_balance`）
 */
@Mapper
public interface GlAccountBalanceMapper extends BaseMapper<GlAccountBalance> {
}
