package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 劳动合同（V1_2 人力资源重新设计模型 · C-雇佣生命周期）
 * 合同有独立法定生命周期，保留单表；续签通过新合同行 + 旧合同状态变更表达
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_labor_contract")
public class HrLaborContract {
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

    /** 员工 */
    private Long employeeId;

    /** 合同编号 */
    private String contractNo;

    /** 合同类型字典：FIXED/OPEN/INTERNSHIP/OUTSOURCE */
    private String contractType;

    /** 生效日期 */
    private LocalDate startDate;

    /** 到期日期，无固定期限可空 */
    private LocalDate endDate;

    /** 签订日期 */
    private LocalDate signDate;

    /** 状态 1履行中/2已续签/3已解除/4已到期 */
    private Integer contractStatus;

}
