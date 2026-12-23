package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbReceipt 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_receipt:*）。
 */
@Component
public class ErpTbReceiptApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_receipt/page", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/tree", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/options", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/bind-values", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/{id}", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/{id}/with-children", "erp_cloud_erp_tb_receipt:list");
        m.put("POST /erp_tb_receipt/export", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/import-template", "erp_cloud_erp_tb_receipt:list");
        m.put("GET /erp_tb_receipt/import/failed", "erp_cloud_erp_tb_receipt:list");
        m.put("POST /erp_tb_receipt", "erp_cloud_erp_tb_receipt:add");
        m.put("PUT /erp_tb_receipt", "erp_cloud_erp_tb_receipt:edit");
        m.put("POST /erp_tb_receipt/import", "erp_cloud_erp_tb_receipt:add");
        m.put("POST /erp_tb_receipt/save-with-children", "erp_cloud_erp_tb_receipt:edit");
        m.put("DELETE /erp_tb_receipt/{id}", "erp_cloud_erp_tb_receipt:remove");
        return m;
    }
}
