package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.PayrollBatch;
import org.apache.ibatis.annotations.Mapper;

/**
 * 薪资批次 Mapper（对应表 `payroll_batch`）
 */
@Mapper
public interface PayrollBatchMapper extends BaseMapper<PayrollBatch> {
}
