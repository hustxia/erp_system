package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrJobGrade;
import org.apache.ibatis.annotations.Mapper;

/**
 * 职级 Mapper（对应表 `hr_job_grade`）
 */
@Mapper
public interface HrJobGradeMapper extends BaseMapper<HrJobGrade> {
}
