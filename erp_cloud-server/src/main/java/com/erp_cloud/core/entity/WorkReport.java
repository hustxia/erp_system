package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 工单报工（10.6.5 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("work_report")
public class WorkReport {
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

    /** 报工单号 */
    private String reportNo;

    /** 工单 */
    private Long workOrderId;

    /** 工单行 */
    private Long workOrderItemId;

    /** 工序 */
    private Long operationId;

    /** 报工时间 */
    private LocalDateTime reportTime;

    /** 合格数量 */
    private BigDecimal qualifiedQty;

    /** 报废数量 */
    private BigDecimal scrappedQty;

    /** 工时 */
    private BigDecimal laborHours;

    /** 机时 */
    private BigDecimal machineHours;

    /** 设备 */
    private Long equipmentId;

    /** 操作工 */
    private Long operatorId;

    /** 过账状态 */
    private Integer postStatus;

}
