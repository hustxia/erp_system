package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PartnerAddress;
import org.apache.ibatis.annotations.Mapper;

/**
 * 客商地址 Mapper（对应表 `partner_address`）
 */
@Mapper
public interface PartnerAddressMapper extends BaseMapper<PartnerAddress> {
}
