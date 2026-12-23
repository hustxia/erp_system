package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.HrBankAccount;
import org.apache.ibatis.annotations.Mapper;

/**
 * 员工工资账户 Mapper（对应表 `hr_bank_account`）
 */
@Mapper
public interface HrBankAccountMapper extends BaseMapper<HrBankAccount> {
}
