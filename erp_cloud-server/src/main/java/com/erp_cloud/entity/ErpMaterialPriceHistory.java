package com.erp_cloud.entity;

import java.math.BigDecimal;
import java.time.LocalDate;

import com.baomidou.mybatisplus.annotation.TableName;
import com.erp_cloud.common.entity.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 物料价格历史
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("erp_material_price_history")
public class ErpMaterialPriceHistory extends BaseEntity {

    // <gen:begin key="entity-fields">
    /**
     * 物料分类ID
     */
    private Long categoryId;

    /**
     * 统计期间
     */
    private String statPeriod;

    /**
     * 业务日期
     */
    private LocalDate bizDate;

    /**
     * 数量
     */
    private BigDecimal qty;

    /**
     * 金额
     */
    private BigDecimal amount;

    /**
     * 余额
     */
    private BigDecimal balance;

    /**
     * 业务状态
     */
    private Integer bizStatus;

    /**
     * 物料编码
     */
    private String itemCode;

    /**
     * 排序
     */
    private Integer sort;

    /**
     * 状态
     */
    private Integer status;

    /**
     * 备注
     */
    private String remark;

    /**
     * 责任人ID
     */
    private Long ownerId;

    /**
     * 优先级
     */
    private Integer priority;

    /**
     * 来源
     */
    private String source;

    /**
     * 版本
     */
    private String version;

    /**
     * 生效日期
     */
    private LocalDate effectiveDate;

    /**
     * 失效日期
     */
    private LocalDate expireDate;

    /**
     * 附件数
     */
    private Integer attachmentCount;

    // <gen:end key="entity-fields">
    // ===== 以下为手写区：写在 gen:end 之后的内容，重新生成不会被覆盖 =====
}
