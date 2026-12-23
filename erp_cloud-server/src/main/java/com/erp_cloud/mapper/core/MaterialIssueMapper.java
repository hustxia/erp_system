package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.MaterialIssue;
import org.apache.ibatis.annotations.Mapper;

/**
 * 生产领料单 Mapper（对应表 `material_issue`）
 */
@Mapper
public interface MaterialIssueMapper extends BaseMapper<MaterialIssue> {
}
