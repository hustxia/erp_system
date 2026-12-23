package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrSalaryItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 薪资项目定义 Mapper（对应表 `hr_salary_item`）
 */
@Mapper
public interface HrSalaryItemMapper extends BaseMapper<HrSalaryItem> {
}
