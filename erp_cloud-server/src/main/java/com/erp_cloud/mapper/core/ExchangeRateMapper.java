package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ExchangeRate;
import org.apache.ibatis.annotations.Mapper;

/**
 * 汇率 Mapper（对应表 `exchange_rate`）
 */
@Mapper
public interface ExchangeRateMapper extends BaseMapper<ExchangeRate> {
}
