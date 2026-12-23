package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 库存余额（10.5.2 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("inv_stock")
public class InvStock {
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

    /** 物料 */
    private Long materialId;

    /** 仓库 */
    private Long warehouseId;

    /** 库位 */
    private Long locationId;

    /** 批次；无批次使用空字符串 */
    private String batchNo;

    /** 货主，用于 VMI/寄售 */
    private Long stockOwnerId;

    /** 库存状态 */
    private Integer stockStatus;

    /** 现存数量 */
    private BigDecimal onHandQty;

    /** 预占数量 */
    private BigDecimal reservedQty;

    /** 冻结数量 */
    private BigDecimal frozenQty;

    /** 可用量，由现存-预占-冻结计算 */
    private BigDecimal availableQty;

    /** 移动平均单位成本 */
    private BigDecimal unitCost;

    /** 库存金额 */
    private BigDecimal totalAmount;

    /** 最后库存事务 */
    private Long lastTransactionId;

}
