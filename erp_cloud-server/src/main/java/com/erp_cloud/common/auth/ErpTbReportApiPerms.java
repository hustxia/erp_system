package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbReport 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_report:*）。
 */
@Component
public class ErpTbReportApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_report/page", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/tree", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/options", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/bind-values", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/{id}", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/{id}/with-children", "erp_cloud_erp_tb_report:list");
        m.put("POST /erp_tb_report/export", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/import-template", "erp_cloud_erp_tb_report:list");
        m.put("GET /erp_tb_report/import/failed", "erp_cloud_erp_tb_report:list");
        m.put("POST /erp_tb_report", "erp_cloud_erp_tb_report:add");
        m.put("PUT /erp_tb_report", "erp_cloud_erp_tb_report:edit");
        m.put("POST /erp_tb_report/import", "erp_cloud_erp_tb_report:add");
        m.put("POST /erp_tb_report/save-with-children", "erp_cloud_erp_tb_report:edit");
        m.put("DELETE /erp_tb_report/{id}", "erp_cloud_erp_tb_report:remove");
        return m;
    }
}
