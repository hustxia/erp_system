package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbFxPosition 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_fx_position:*）。
 */
@Component
public class ErpTbFxPositionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_fx_position/page", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/tree", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/options", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/bind-values", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/{id}", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/{id}/with-children", "erp_cloud_erp_tb_fx_position:list");
        m.put("POST /erp_tb_fx_position/export", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/import-template", "erp_cloud_erp_tb_fx_position:list");
        m.put("GET /erp_tb_fx_position/import/failed", "erp_cloud_erp_tb_fx_position:list");
        m.put("POST /erp_tb_fx_position", "erp_cloud_erp_tb_fx_position:add");
        m.put("PUT /erp_tb_fx_position", "erp_cloud_erp_tb_fx_position:edit");
        m.put("POST /erp_tb_fx_position/import", "erp_cloud_erp_tb_fx_position:add");
        m.put("POST /erp_tb_fx_position/save-with-children", "erp_cloud_erp_tb_fx_position:edit");
        m.put("DELETE /erp_tb_fx_position/{id}", "erp_cloud_erp_tb_fx_position:remove");
        return m;
    }
}
