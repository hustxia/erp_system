package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.ArReceipt;
import org.apache.ibatis.annotations.Mapper;

/**
 * 收款单 Mapper（对应表 `ar_receipt`）
 */
@Mapper
public interface ArReceiptMapper extends BaseMapper<ArReceipt> {
}
