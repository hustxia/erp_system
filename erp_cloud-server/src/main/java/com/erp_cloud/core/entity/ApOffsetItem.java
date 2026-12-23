package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 应付核销明细（10.3.12 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("ap_offset_item")
public class ApOffsetItem {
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

    /** 核销单 */
    private Long offsetId;

    /** 行号 */
    private Integer lineNo;

    /** 发票/预付款/贷项通知 */
    private String sourceDocType;

    /** 来源单据 */
    private Long sourceDocId;

    /** 发票/付款单 */
    private String targetDocType;

    /** 目标单据 */
    private Long targetDocId;

    /** 核销金额 */
    private BigDecimal offsetAmount;

}
