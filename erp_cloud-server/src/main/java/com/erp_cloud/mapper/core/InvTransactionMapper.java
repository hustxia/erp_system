package com.erp_cloud.mapper.core;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.erp_cloud.core.entity.InvTransaction;
import org.apache.ibatis.annotations.Mapper;

/**
 * 库存事务（不可变流水） Mapper（对应表 `inv_transaction`）
 */
@Mapper
public interface InvTransactionMapper extends BaseMapper<InvTransaction> {
}
