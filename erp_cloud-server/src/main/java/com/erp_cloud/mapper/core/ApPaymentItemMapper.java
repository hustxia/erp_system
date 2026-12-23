package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApPaymentItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 付款核销明细 Mapper（对应表 `ap_payment_item`）
 */
@Mapper
public interface ApPaymentItemMapper extends BaseMapper<ApPaymentItem> {
}
