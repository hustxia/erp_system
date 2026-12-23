package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Currency;
import org.apache.ibatis.annotations.Mapper;

/**
 * 币种 Mapper（对应表 `currency`）
 */
@Mapper
public interface CurrencyMapper extends BaseMapper<Currency> {
}
