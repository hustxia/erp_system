package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ApInvoice;
import org.apache.ibatis.annotations.Mapper;

/**
 * 采购发票/应付单 Mapper（对应表 `ap_invoice`）
 */
@Mapper
public interface ApInvoiceMapper extends BaseMapper<ApInvoice> {
}
