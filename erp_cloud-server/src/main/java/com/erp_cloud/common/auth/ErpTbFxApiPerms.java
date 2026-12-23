package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbFx 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_fx:*）。
 */
@Component
public class ErpTbFxApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_fx/page", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/tree", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/options", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/bind-values", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/{id}", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/{id}/with-children", "erp_cloud_erp_tb_fx:list");
        m.put("POST /erp_tb_fx/export", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/import-template", "erp_cloud_erp_tb_fx:list");
        m.put("GET /erp_tb_fx/import/failed", "erp_cloud_erp_tb_fx:list");
        m.put("POST /erp_tb_fx", "erp_cloud_erp_tb_fx:add");
        m.put("PUT /erp_tb_fx", "erp_cloud_erp_tb_fx:edit");
        m.put("POST /erp_tb_fx/import", "erp_cloud_erp_tb_fx:add");
        m.put("POST /erp_tb_fx/save-with-children", "erp_cloud_erp_tb_fx:edit");
        m.put("DELETE /erp_tb_fx/{id}", "erp_cloud_erp_tb_fx:remove");
        return m;
    }
}
