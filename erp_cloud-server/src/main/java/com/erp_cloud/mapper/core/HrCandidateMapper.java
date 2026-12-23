package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrCandidate;
import org.apache.ibatis.annotations.Mapper;

/**
 * 候选人 Mapper（对应表 `hr_candidate`）
 */
@Mapper
public interface HrCandidateMapper extends BaseMapper<HrCandidate> {
}
