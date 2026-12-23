package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 销售发票明细（10.4.6 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("ar_invoice_item")
public class ArInvoiceItem {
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

    /** 发票 */
    private Long invoiceId;

    /** 行号 */
    private Integer lineNo;

    /** 发货来源行 */
    private Long deliveryItemId;

    /** 物料 */
    private Long materialId;

    /** 开票数量 */
    private BigDecimal qty;

    /** 单位 */
    private Long uomId;

    /** 未税单价 */
    private BigDecimal unitPrice;

    /** 税率 */
    private BigDecimal taxRate;

    /** 未税金额 */
    private BigDecimal netAmount;

    /** 税额 */
    private BigDecimal taxAmount;

    /** 含税金额 */
    private BigDecimal grossAmount;

}
