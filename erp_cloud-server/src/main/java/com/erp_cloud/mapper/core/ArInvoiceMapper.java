package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArInvoice;
import org.apache.ibatis.annotations.Mapper;

/**
 * 销售发票/应收单 Mapper（对应表 `ar_invoice`）
 */
@Mapper
public interface ArInvoiceMapper extends BaseMapper<ArInvoice> {
}
