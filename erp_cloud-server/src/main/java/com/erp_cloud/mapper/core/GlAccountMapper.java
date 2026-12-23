package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.GlAccount;
import org.apache.ibatis.annotations.Mapper;

/**
 * 会计科目 Mapper（对应表 `gl_account`）
 */
@Mapper
public interface GlAccountMapper extends BaseMapper<GlAccount> {
}
