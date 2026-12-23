package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PayrollItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 薪资明细 Mapper（对应表 `payroll_item`）
 */
@Mapper
public interface PayrollItemMapper extends BaseMapper<PayrollItem> {
}
