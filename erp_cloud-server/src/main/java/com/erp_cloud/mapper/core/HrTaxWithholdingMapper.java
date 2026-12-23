package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrTaxWithholding;
import org.apache.ibatis.annotations.Mapper;

/**
 * 个税累计预扣 Mapper（对应表 `hr_tax_withholding`）
 */
@Mapper
public interface HrTaxWithholdingMapper extends BaseMapper<HrTaxWithholding> {
}
