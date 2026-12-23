package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysSms 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_sms:*）。
 */
@Component
public class ErpSysSmsApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_sms/page", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/tree", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/options", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/bind-values", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/{id}", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/{id}/with-children", "erp_cloud_erp_sys_sms:list");
        m.put("POST /erp_sys_sms/export", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/import-template", "erp_cloud_erp_sys_sms:list");
        m.put("GET /erp_sys_sms/import/failed", "erp_cloud_erp_sys_sms:list");
        m.put("POST /erp_sys_sms", "erp_cloud_erp_sys_sms:add");
        m.put("PUT /erp_sys_sms", "erp_cloud_erp_sys_sms:edit");
        m.put("POST /erp_sys_sms/import", "erp_cloud_erp_sys_sms:add");
        m.put("POST /erp_sys_sms/save-with-children", "erp_cloud_erp_sys_sms:edit");
        m.put("DELETE /erp_sys_sms/{id}", "erp_cloud_erp_sys_sms:remove");
        return m;
    }
}
