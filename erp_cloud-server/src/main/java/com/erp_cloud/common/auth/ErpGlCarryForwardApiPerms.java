package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlCarryForward 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_carry_forward:*）。
 */
@Component
public class ErpGlCarryForwardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_carry_forward/page", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/tree", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/options", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/bind-values", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/{id}", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/{id}/with-children", "erp_cloud_erp_gl_carry_forward:list");
        m.put("POST /erp_gl_carry_forward/export", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/import-template", "erp_cloud_erp_gl_carry_forward:list");
        m.put("GET /erp_gl_carry_forward/import/failed", "erp_cloud_erp_gl_carry_forward:list");
        m.put("POST /erp_gl_carry_forward", "erp_cloud_erp_gl_carry_forward:add");
        m.put("PUT /erp_gl_carry_forward", "erp_cloud_erp_gl_carry_forward:edit");
        m.put("POST /erp_gl_carry_forward/import", "erp_cloud_erp_gl_carry_forward:add");
        m.put("POST /erp_gl_carry_forward/save-with-children", "erp_cloud_erp_gl_carry_forward:edit");
        m.put("DELETE /erp_gl_carry_forward/{id}", "erp_cloud_erp_gl_carry_forward:remove");
        return m;
    }
}
