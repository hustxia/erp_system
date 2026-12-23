package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApPayment;
import org.apache.ibatis.annotations.Mapper;

/**
 * 付款单 Mapper（对应表 `ap_payment`）
 */
@Mapper
public interface ApPaymentMapper extends BaseMapper<ApPayment> {
}
