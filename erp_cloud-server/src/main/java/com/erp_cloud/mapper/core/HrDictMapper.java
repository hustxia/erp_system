package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrDict;
import org.apache.ibatis.annotations.Mapper;

/**
 * 人力字典值 Mapper（对应表 `hr_dict`）
 */
@Mapper
public interface HrDictMapper extends BaseMapper<HrDict> {
}
