package com.erp_cloud.entity;

import java.math.BigDecimal;
import java.time.LocalDate;

import com.baomidou.mybatisplus.annotation.TableName;
import com.erp_cloud.common.entity.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 作业动因
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("erp_cost_activity_driver")
public class ErpCostActivityDriver extends BaseEntity {

    // <gen:begin key="entity-fields">
    /**
     * 成本对象ID
     */
    private Long costObjectId;

    /**
     * 编码
     */
    private String code;

    /**
     * 名称
     */
    private String name;

    /**
     * 负责人
     */
    private String ownerName;

    /**
     * 是否启用
     */
    private Integer isEnabled;

    /**
     * 成本项目
     */
    private String costItem;

    /**
     * 成本金额
     */
    private BigDecimal costAmount;

    /**
     * 标准成本
     */
    private BigDecimal standardCost;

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
