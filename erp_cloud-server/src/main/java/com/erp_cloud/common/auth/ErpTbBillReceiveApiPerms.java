package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBillReceive 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bill_receive:*）。
 */
@Component
public class ErpTbBillReceiveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bill_receive/page", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/tree", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/options", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/bind-values", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/{id}", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/{id}/with-children", "erp_cloud_erp_tb_bill_receive:list");
        m.put("POST /erp_tb_bill_receive/export", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/import-template", "erp_cloud_erp_tb_bill_receive:list");
        m.put("GET /erp_tb_bill_receive/import/failed", "erp_cloud_erp_tb_bill_receive:list");
        m.put("POST /erp_tb_bill_receive", "erp_cloud_erp_tb_bill_receive:add");
        m.put("PUT /erp_tb_bill_receive", "erp_cloud_erp_tb_bill_receive:edit");
        m.put("POST /erp_tb_bill_receive/import", "erp_cloud_erp_tb_bill_receive:add");
        m.put("POST /erp_tb_bill_receive/save-with-children", "erp_cloud_erp_tb_bill_receive:edit");
        m.put("DELETE /erp_tb_bill_receive/{id}", "erp_cloud_erp_tb_bill_receive:remove");
        return m;
    }
}
