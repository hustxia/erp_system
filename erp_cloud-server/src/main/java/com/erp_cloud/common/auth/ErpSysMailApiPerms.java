package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysMail 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_mail:*）。
 */
@Component
public class ErpSysMailApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_mail/page", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/tree", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/options", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/bind-values", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/{id}", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/{id}/with-children", "erp_cloud_erp_sys_mail:list");
        m.put("POST /erp_sys_mail/export", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/import-template", "erp_cloud_erp_sys_mail:list");
        m.put("GET /erp_sys_mail/import/failed", "erp_cloud_erp_sys_mail:list");
        m.put("POST /erp_sys_mail", "erp_cloud_erp_sys_mail:add");
        m.put("PUT /erp_sys_mail", "erp_cloud_erp_sys_mail:edit");
        m.put("POST /erp_sys_mail/import", "erp_cloud_erp_sys_mail:add");
        m.put("POST /erp_sys_mail/save-with-children", "erp_cloud_erp_sys_mail:edit");
        m.put("DELETE /erp_sys_mail/{id}", "erp_cloud_erp_sys_mail:remove");
        return m;
    }
}
