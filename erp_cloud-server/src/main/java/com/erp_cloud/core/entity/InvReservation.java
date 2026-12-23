package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 库存预占（10.5.3 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("inv_reservation")
public class InvReservation {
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

    /** 预占单号 */
    private String reservationNo;

    /** 销售订单/工单/调拨 */
    private String sourceType;

    /** 来源单据 */
    private Long sourceId;

    /** 来源行 */
    private Long sourceLineId;

    /** 物料 */
    private Long materialId;

    /** 仓库 */
    private Long warehouseId;

    /** 库位 */
    private Long locationId;

    /** 批次 */
    private String batchNo;

    /** 预占数量 */
    private BigDecimal reservedQty;

    /** 已释放数量 */
    private BigDecimal releasedQty;

    /** 已消耗数量 */
    private BigDecimal consumedQty;

    /** 失效时间 */
    private LocalDateTime expireTime;

    /** 有效/部分消耗/已释放/已失效 */
    private Integer status;

}
