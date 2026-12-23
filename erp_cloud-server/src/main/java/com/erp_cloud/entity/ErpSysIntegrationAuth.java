package com.erp_cloud.entity;

import java.time.LocalDate;

import com.baomidou.mybatisplus.annotation.TableName;
import com.erp_cloud.common.entity.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 接口授权记录
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("erp_sys_integration_auth")
public class ErpSysIntegrationAuth extends BaseEntity {

    // <gen:begin key="entity-fields">
    /**
     * 用户ID
     */
    private Long userId;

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
     * 角色ID
     */
    private Long roleId;

    /**
     * 账号
     */
    private String username;

    /**
     * 姓名
     */
    private String realName;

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
