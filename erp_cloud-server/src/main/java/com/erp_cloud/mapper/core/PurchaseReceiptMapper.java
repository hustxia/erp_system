package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PurchaseReceipt;
import org.apache.ibatis.annotations.Mapper;

/**
 * 收货单头 Mapper（对应表 `purchase_receipt`）
 */
@Mapper
public interface PurchaseReceiptMapper extends BaseMapper<PurchaseReceipt> {
}
