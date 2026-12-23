package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPayrollEntry;
import org.apache.ibatis.annotations.Mapper;

/**
 * 薪资项目明细行 Mapper（对应表 `hr_payroll_entry`）
 */
@Mapper
public interface HrPayrollEntryMapper extends BaseMapper<HrPayrollEntry> {
}
