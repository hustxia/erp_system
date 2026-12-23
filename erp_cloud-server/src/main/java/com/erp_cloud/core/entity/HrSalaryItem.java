package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 薪资项目定义（V1_2 人力资源重新设计模型 · B-字典与配置）
 * 薪资项配置化：新增奖金/津贴/社保/个税只需新增配置行，零 DDL；彻底取代 payroll_item 硬编码 11 个金额列
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_salary_item")
public class HrSalaryItem {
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

    /** 薪资项目编码 */
    private String itemCode;

    /** 薪资项目名称 */
    private String itemName;

    /** 类别 1应发/2代扣代缴/3其他扣款/4企业承担 */
    private Integer itemCategory;

    /** 计税口径 1税前/2税后/3免税 */
    private Integer taxMode;

    /** 是否法定项目 1是/0否 */
    private Integer isStatutory;

    /** 对应成本/负债科目（复用 gl_account） */
    private Long glAccountId;

    /** 计算规则标识 */
    private String calcRule;

    /** 状态 1启用/0停用 */
    private Integer status;

}
