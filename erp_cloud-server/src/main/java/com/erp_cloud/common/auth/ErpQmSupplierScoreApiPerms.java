package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmSupplierScore 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_supplier_score:*）。
 */
@Component
public class ErpQmSupplierScoreApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_supplier_score/page", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/tree", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/options", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/bind-values", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/{id}", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/{id}/with-children", "erp_cloud_erp_qm_supplier_score:list");
        m.put("POST /erp_qm_supplier_score/export", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/import-template", "erp_cloud_erp_qm_supplier_score:list");
        m.put("GET /erp_qm_supplier_score/import/failed", "erp_cloud_erp_qm_supplier_score:list");
        m.put("POST /erp_qm_supplier_score", "erp_cloud_erp_qm_supplier_score:add");
        m.put("PUT /erp_qm_supplier_score", "erp_cloud_erp_qm_supplier_score:edit");
        m.put("POST /erp_qm_supplier_score/import", "erp_cloud_erp_qm_supplier_score:add");
        m.put("POST /erp_qm_supplier_score/save-with-children", "erp_cloud_erp_qm_supplier_score:edit");
        m.put("DELETE /erp_qm_supplier_score/{id}", "erp_cloud_erp_qm_supplier_score:remove");
        return m;
    }
}
