package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 库存事务（不可变流水）（10.5.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("inv_transaction")
public class InvTransaction {
    /** 统一雪花 ID，应用生成 */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    private Long id;

    /** 所属公司 */
    private Long companyId;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 更新时间 */
    private LocalDateTime updatedAt;

    /** 创建人用户 ID */
    private Long createdBy;

    /** 最后更新人 */
    private Long updatedBy;

    /** 乐观锁版本 */
    private Long rowVersion;

    /** 库存事务号 */
    private String transactionNo;

    /** 采购入库/销售出库/生产领料/完工入库/调拨/盘点/冻结/调整 */
    private Integer transactionType;

    /** 过账时间 */
    private LocalDateTime transactionTime;

    /** 物料 */
    private Long materialId;

    /** 仓库 */
    private Long warehouseId;

    /** 库位 */
    private Long locationId;

    /** 批次 */
    private String batchNo;

    /** 序列号 */
    private String serialNo;

    /** 库存状态 */
    private Integer stockStatus;

    /** 有符号变动数量，入正出负 */
    private BigDecimal qty;

    /** 基本库存单位 */
    private Long uomId;

    /** 单位成本 */
    private BigDecimal unitCost;

    /** 变动金额 */
    private BigDecimal amount;

    /** 成本币种 */
    private String currencyCode;

    /** 来源业务类型 */
    private String sourceType;

    /** 来源单据 */
    private Long sourceId;

    /** 来源单据行 */
    private Long sourceLineId;

    /** 来源行号快照 */
    private Integer sourceLineNo;

    /** 幂等键，防止重复过账 */
    private String idempotencyKey;

    /** 事务后数量快照 */
    private BigDecimal balanceQtyAfter;

    /** 被红冲事务 */
    private Long reversalOfId;

}
