package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPayrollBatch;
import org.apache.ibatis.annotations.Mapper;

/**
 * 薪资批次 Mapper（对应表 `hr_payroll_batch`）
 */
@Mapper
public interface HrPayrollBatchMapper extends BaseMapper<HrPayrollBatch> {
}
