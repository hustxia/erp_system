package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Org;
import org.apache.ibatis.annotations.Mapper;

/**
 * 组织部门 Mapper（对应表 `org`）
 */
@Mapper
public interface OrgMapper extends BaseMapper<Org> {
}
