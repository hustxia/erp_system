package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.WorkReport;
import org.apache.ibatis.annotations.Mapper;

/**
 * 工单报工 Mapper（对应表 `work_report`）
 */
@Mapper
public interface WorkReportMapper extends BaseMapper<WorkReport> {
}
