package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * BOM 明细（10.6.2 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("bom_item")
public class BomItem {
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

    /** BOM */
    private Long bomId;

    /** 行号 */
    private Integer lineNo;

    /** 子件物料 */
    private Long componentMaterialId;

    /** 每基准用量的子件数量 */
    private BigDecimal qtyPerBase;

    /** 子件单位 */
    private Long uomId;

    /** 损耗率，0～100 */
    private BigDecimal scrapRate;

    /** 投入工序 */
    private Long operationId;

    /** 替代料组 */
    private Long substituteGroupId;

    /** 是否关键件 */
    private Integer isCritical;

    /** 行生效日期 */
    private LocalDate effectiveDate;

    /** 行失效日期 */
    private LocalDate expireDate;

}
