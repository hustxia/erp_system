package com.erp_cloud.core.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 客商（10.2.11 核心闭环模型）
 * 字段严格对应 db/migration/V1_0__core_business_model.sql，统一雪花 ID 与乐观锁。
 */
@Data
@TableName("partner")
public class Partner {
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

    /** 客商编码 */
    private String partnerCode;

    /** 客商名称 */
    private String partnerName;

    /** 客户/供应商/两者 */
    private Integer partnerType;

    /** 统一社会信用代码 */
    private String creditCode;

    /** 税号 */
    private String taxNo;

    /** 信用额度 */
    private BigDecimal creditLimit;

    /** 默认账期 */
    private Integer paymentTermDays;

    /** 主数据状态 */
    private Integer status;

}
