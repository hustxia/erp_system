package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Company;
import org.apache.ibatis.annotations.Mapper;

/**
 * 公司 Mapper（对应表 `company`）
 */
@Mapper
public interface CompanyMapper extends BaseMapper<Company> {
}
