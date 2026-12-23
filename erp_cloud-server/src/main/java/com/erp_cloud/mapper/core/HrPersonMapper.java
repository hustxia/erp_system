package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrPerson;
import org.apache.ibatis.annotations.Mapper;

/**
 * 自然人 Mapper（对应表 `hr_person`）
 */
@Mapper
public interface HrPersonMapper extends BaseMapper<HrPerson> {
}
