package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 生产工单行（10.6.4 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("work_order_item")
public class WorkOrderItem {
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

    /** 工单 */
    private Long workOrderId;

    /** 行号 */
    private Integer lineNo;

    /** 产品物料 */
    private Long materialId;

    /** 计划数量 */
    private BigDecimal plannedQty;

    /** 完工数量 */
    private BigDecimal completedQty;

    /** 报废数量 */
    private BigDecimal scrappedQty;

    /** 单位 */
    private Long uomId;

    /** 完工入库仓库 */
    private Long warehouseId;

}
