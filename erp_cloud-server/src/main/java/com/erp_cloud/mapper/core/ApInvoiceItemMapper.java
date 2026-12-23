package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApInvoiceItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 采购发票明细 Mapper（对应表 `ap_invoice_item`）
 */
@Mapper
public interface ApInvoiceItemMapper extends BaseMapper<ApInvoiceItem> {
}
