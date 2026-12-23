package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoSubcontractItem 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_subcontract_item:*）。
 */
@Component
public class ErpWoSubcontractItemApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_subcontract_item/page", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/tree", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/options", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/bind-values", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/{id}", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/{id}/with-children", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("POST /erp_wo_subcontract_item/export", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/import-template", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("GET /erp_wo_subcontract_item/import/failed", "erp_cloud_erp_wo_subcontract_item:list");
        m.put("POST /erp_wo_subcontract_item", "erp_cloud_erp_wo_subcontract_item:add");
        m.put("PUT /erp_wo_subcontract_item", "erp_cloud_erp_wo_subcontract_item:edit");
        m.put("POST /erp_wo_subcontract_item/import", "erp_cloud_erp_wo_subcontract_item:add");
        m.put("POST /erp_wo_subcontract_item/save-with-children", "erp_cloud_erp_wo_subcontract_item:edit");
        m.put("DELETE /erp_wo_subcontract_item/{id}", "erp_cloud_erp_wo_subcontract_item:remove");
        return m;
    }
}
