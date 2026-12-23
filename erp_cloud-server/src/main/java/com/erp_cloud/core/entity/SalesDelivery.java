package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 发货单头（10.4.3 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("sales_delivery")
public class SalesDelivery {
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

    /** 发货单号 */
    private String deliveryNo;

    /** 发货日期 */
    private LocalDate deliveryDate;

    /** 客户 */
    private Long customerId;

    /** 发货仓库 */
    private Long warehouseId;

    /** 收货地址 */
    private Long shipToAddressId;

    /** 承运商 */
    private Long carrierId;

    /** 物流单号 */
    private String trackingNo;

    /** 单据状态 */
    private Integer docStatus;

    /** 库存过账状态 */
    private Integer postStatus;

    /** 过账时间 */
    private LocalDateTime postedAt;

}
