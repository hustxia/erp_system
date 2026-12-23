package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PurchaseRequest;
import org.apache.ibatis.annotations.Mapper;

/**
 * 采购申请头 Mapper（对应表 `purchase_request`）
 */
@Mapper
public interface PurchaseRequestMapper extends BaseMapper<PurchaseRequest> {
}
