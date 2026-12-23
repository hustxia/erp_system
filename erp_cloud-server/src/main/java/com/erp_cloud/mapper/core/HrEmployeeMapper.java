package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrEmployee;
import org.apache.ibatis.annotations.Mapper;

/**
 * 员工雇佣关系 Mapper（对应表 `hr_employee`）
 */
@Mapper
public interface HrEmployeeMapper extends BaseMapper<HrEmployee> {
}
