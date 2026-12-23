package com.erp_cloud.entity;

import java.time.LocalDate;

import com.baomidou.mybatisplus.annotation.TableName;
import com.erp_cloud.common.entity.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 公司授权
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("erp_company_auth")
public class ErpCompanyAuth extends BaseEntity {

    // <gen:begin key="entity-fields">
    /**
     * 公司ID
     */
    private Long companyId;

    /**
     * 关联对象ID
     */
    private Long refId;

    /**
     * 关联类型
     */
    private String refType;

    /**
     * 排序号
     */
    private Integer sortNo;

    /**
     * 是否启用
     */
    private Integer isEnabled;

    /**
     * 组织编码
     */
    private String orgCode;

    /**
     * 组织名称
     */
    private String orgName;

    /**
     * 币种
     */
    private String currency;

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
