package com.erp_cloud.core.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 自然人（V1_2 人力资源重新设计模型 · A-身份与组织）
 * 自然人身份唯一，与雇佣关系解耦；姓名与证件只维护一处，杜绝 employee 表冗余
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_person")
public class HrPerson {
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

    /** 自然人编码 */
    private String personNo;

    /** 姓名 */
    private String personName;

    /** 证件类型字典 1身份证/2护照/3港澳台通行证 */
    private Integer idType;

    /** 证件号摘要，敏感信息加密存储 */
    private String idNoHash;

    /** 性别 1男/2女/9未知 */
    private Integer gender;

    /** 出生日期 */
    private LocalDate birthDate;

    /** 手机号摘要 */
    private String phoneHash;

    /** 电子邮箱 */
    private String email;

    /** 紧急联系人 */
    private String emergencyContact;

    /** 紧急联系人电话摘要 */
    private String emergencyPhoneHash;

}
