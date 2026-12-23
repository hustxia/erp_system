package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 人力字典值（V1_2 人力资源重新设计模型 · B-字典与配置）
 * 一套字典替代假期类型/班次异常/离职原因/招聘渠道/考核等级等 10+ 张同构模板表
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_dict")
public class HrDict {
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

    /** 字典类型：ID_TYPE/EVENT_TYPE/LEAVE_TYPE/REQUEST_TYPE/CONTRACT_TYPE/REASON/CHANNEL/STAGE/GRADE/RESULT/PAY_FREQ/EXCEPTION */
    private String dictType;

    /** 字典编码 */
    private String dictCode;

    /** 字典名称 */
    private String dictName;

    /** 显示顺序 */
    private Integer sortNo;

    /** 是否启用 1是/0否 */
    private Integer isActive;

}
