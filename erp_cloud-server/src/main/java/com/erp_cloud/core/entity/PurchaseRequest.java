package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 采购申请头（10.3.1 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("purchase_request")
public class PurchaseRequest {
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

    /** 申请单号 */
    private String requestNo;

    /** 申请日期 */
    private LocalDate requestDate;

    /** 申请组织 */
    private Long orgId;

    /** 申请人 */
    private Long requesterId;

    /** 最晚需求日期 */
    private LocalDate requiredDate;

    /** 常规/紧急/补货/项目 */
    private Integer requestType;

    /** 申请金额合计 */
    private BigDecimal totalAmount;

    /** 单据状态 */
    private Integer docStatus;

    /** 审批状态 */
    private Integer approvalStatus;

    /** 审批人 */
    private Long approvedBy;

    /** 审批时间 */
    private LocalDateTime approvedAt;

}
