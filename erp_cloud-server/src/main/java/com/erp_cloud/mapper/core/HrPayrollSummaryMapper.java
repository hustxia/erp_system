package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPayrollSummary;
import org.apache.ibatis.annotations.Mapper;

/**
 * 员工薪资汇总 Mapper（对应表 `hr_payroll_summary`）
 */
@Mapper
public interface HrPayrollSummaryMapper extends BaseMapper<HrPayrollSummary> {
}
