package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApDebitNote 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_debit_note:*）。
 */
@Component
public class ErpApDebitNoteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_debit_note/page", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/tree", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/options", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/bind-values", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/{id}", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/{id}/with-children", "erp_cloud_erp_ap_debit_note:list");
        m.put("POST /erp_ap_debit_note/export", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/import-template", "erp_cloud_erp_ap_debit_note:list");
        m.put("GET /erp_ap_debit_note/import/failed", "erp_cloud_erp_ap_debit_note:list");
        m.put("POST /erp_ap_debit_note", "erp_cloud_erp_ap_debit_note:add");
        m.put("PUT /erp_ap_debit_note", "erp_cloud_erp_ap_debit_note:edit");
        m.put("POST /erp_ap_debit_note/import", "erp_cloud_erp_ap_debit_note:add");
        m.put("POST /erp_ap_debit_note/save-with-children", "erp_cloud_erp_ap_debit_note:edit");
        m.put("DELETE /erp_ap_debit_note/{id}", "erp_cloud_erp_ap_debit_note:remove");
        return m;
    }
}
