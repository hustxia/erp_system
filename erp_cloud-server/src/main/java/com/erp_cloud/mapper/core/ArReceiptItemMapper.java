package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArReceiptItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 收款核销明细 Mapper（对应表 `ar_receipt_item`）
 */
@Mapper
public interface ArReceiptItemMapper extends BaseMapper<ArReceiptItem> {
}
