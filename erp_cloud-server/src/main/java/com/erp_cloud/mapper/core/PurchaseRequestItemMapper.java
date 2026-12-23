package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PurchaseRequestItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 采购申请明细 Mapper（对应表 `purchase_request_item`）
 */
@Mapper
public interface PurchaseRequestItemMapper extends BaseMapper<PurchaseRequestItem> {
}
