package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 物料（10.2.8 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("material")
public class Material {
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

    /** 物料编码 */
    private String materialCode;

    /** 物料名称 */
    private String materialName;

    /** 规格型号 */
    private String specification;

    /** 物料分类 */
    private Long categoryId;

    /** 基本计量单位 */
    private Long baseUomId;

    /** 采购单位 */
    private Long purchaseUomId;

    /** 库存单位 */
    private Long stockUomId;

    /** 销售单位 */
    private Long saleUomId;

    /** 原材料/半成品/产成品/服务/虚拟件 */
    private Integer itemType;

    /** 无/批次/序列号 */
    private Integer trackingType;

    /** 保质天数 */
    private Integer shelfLifeDays;

    /** 标准成本 */
    private BigDecimal standardCost;

    /** 主数据状态 */
    private Integer status;

}
