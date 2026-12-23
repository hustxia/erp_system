package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 收货单头（10.3.5 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_receipt")
public class PurchaseReceipt {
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

    /** 收货单号 */
    private String receiptNo;

    /** 收货日期 */
    private LocalDate receiptDate;

    /** 供应商 */
    private Long supplierId;

    /** 收货仓库 */
    private Long warehouseId;

    /** 采购订单/委外/退货 */
    private String sourceType;

    /** 来源单据 */
    private Long sourceId;

    /** 单据状态 */
    private Integer docStatus;

    /** 库存过账状态 */
    private Integer postStatus;

    /** 过账时间 */
    private LocalDateTime postedAt;

}
