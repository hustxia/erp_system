package com.erp_cloud.entity;

import java.math.BigDecimal;
import java.time.LocalDate;

import com.baomidou.mybatisplus.annotation.TableName;
import com.erp_cloud.common.entity.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 异常处理
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("erp_qm_quality_issue_handle")
public class ErpQmQualityIssueHandle extends BaseEntity {

    // <gen:begin key="entity-fields">
    /**
     * 物料ID
     */
    private Long materialId;

    /**
     * 单据编号
     */
    private String docNo;

    /**
     * 业务日期
     */
    private LocalDate bizDate;

    /**
     * 业务部门
     */
    private String deptName;

    /**
     * 经办人
     */
    private String handler;

    /**
     * 金额合计
     */
    private BigDecimal totalAmount;

    /**
     * 业务状态
     */
    private Integer bizStatus;

    /**
     * 审批状态
     */
    private Integer approveStatus;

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
