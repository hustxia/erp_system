package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.InvReservation;
import org.apache.ibatis.annotations.Mapper;

/**
 * 库存预占 Mapper（对应表 `inv_reservation`）
 */
@Mapper
public interface InvReservationMapper extends BaseMapper<InvReservation> {
}
