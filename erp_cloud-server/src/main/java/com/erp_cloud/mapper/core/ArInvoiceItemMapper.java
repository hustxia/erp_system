package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArInvoiceItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 销售发票明细 Mapper（对应表 `ar_invoice_item`）
 */
@Mapper
public interface ArInvoiceItemMapper extends BaseMapper<ArInvoiceItem> {
}
