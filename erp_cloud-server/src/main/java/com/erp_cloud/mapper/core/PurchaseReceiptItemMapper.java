package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PurchaseReceiptItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 收货明细 Mapper（对应表 `purchase_receipt_item`）
 */
@Mapper
public interface PurchaseReceiptItemMapper extends BaseMapper<PurchaseReceiptItem> {
}
