package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrLaborContract;
import org.apache.ibatis.annotations.Mapper;

/**
 * 劳动合同 Mapper（对应表 `hr_labor_contract`）
 */
@Mapper
public interface HrLaborContractMapper extends BaseMapper<HrLaborContract> {
}
