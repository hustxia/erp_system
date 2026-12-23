package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 生产工单（10.6.3 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("work_order")
public class WorkOrder {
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

    /** 工单号 */
    private String workOrderNo;

    /** 产品物料 */
    private Long materialId;

    /** 使用 BOM */
    private Long bomId;

    /** 计划数量 */
    private BigDecimal plannedQty;

    /** 累计合格完工数量 */
    private BigDecimal completedQty;

    /** 累计报废数量 */
    private BigDecimal scrappedQty;

    /** 单位 */
    private Long uomId;

    /** 车间 */
    private Long workshopId;

    /** 计划开始时间 */
    private LocalDateTime plannedStartAt;

    /** 计划结束时间 */
    private LocalDateTime plannedEndAt;

    /** 实际开始时间 */
    private LocalDateTime actualStartAt;

    /** 实际结束时间 */
    private LocalDateTime actualEndAt;

    /** MPS/MRP/手工 */
    private String sourceType;

    /** 来源单据 */
    private Long sourceId;

    /** 单据状态 */
    private Integer docStatus;

}
