package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.MaterialIssueItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 生产领退料明细 Mapper（对应表 `material_issue_item`）
 */
@Mapper
public interface MaterialIssueItemMapper extends BaseMapper<MaterialIssueItem> {
}
