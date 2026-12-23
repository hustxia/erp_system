package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPerformanceReview;
import org.apache.ibatis.annotations.Mapper;

/**
 * 绩效考核 Mapper（对应表 `hr_performance_review`）
 */
@Mapper
public interface HrPerformanceReviewMapper extends BaseMapper<HrPerformanceReview> {
}
