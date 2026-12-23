package com.erp_cloud.core.entity;

import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 员工工资账户（V1_2 人力资源重新设计模型 · D-考勤与银行）
 * 从原 employee 表拆出，1:N 支持多账户且卡号脱敏
 * 字段严格对应 db/migration/V1_2__hr_model_redesign.sql。
 */
@Data
@TableName("hr_bank_account")
public class HrBankAccount {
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

    /** 开户行编码 */
    private String bankCode;

    /** 账号摘要，敏感信息加密存储 */
    private String accountNoHash;

    /** 户名 */
    private String accountHolder;

    /** 是否主账户 1是/0否 */
    private Integer primaryFlag;

    /** 状态 1有效/0停用 */
    private Integer status;

}
