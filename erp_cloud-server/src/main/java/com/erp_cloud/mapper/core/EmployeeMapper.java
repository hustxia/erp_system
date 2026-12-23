package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.Employee;
import org.apache.ibatis.annotations.Mapper;

/**
 * 员工 Mapper（对应表 `employee`）
 */
@Mapper
public interface EmployeeMapper extends BaseMapper<Employee> {
}
