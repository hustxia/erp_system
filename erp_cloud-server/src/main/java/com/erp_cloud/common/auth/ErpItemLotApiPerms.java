package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemLot 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_lot:*）。
 */
@Component
public class ErpItemLotApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_lot/page", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/tree", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/options", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/bind-values", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/{id}", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/{id}/with-children", "erp_cloud_erp_item_lot:list");
        m.put("POST /erp_item_lot/export", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/import-template", "erp_cloud_erp_item_lot:list");
        m.put("GET /erp_item_lot/import/failed", "erp_cloud_erp_item_lot:list");
        m.put("POST /erp_item_lot", "erp_cloud_erp_item_lot:add");
        m.put("PUT /erp_item_lot", "erp_cloud_erp_item_lot:edit");
        m.put("POST /erp_item_lot/import", "erp_cloud_erp_item_lot:add");
        m.put("POST /erp_item_lot/save-with-children", "erp_cloud_erp_item_lot:edit");
        m.put("DELETE /erp_item_lot/{id}", "erp_cloud_erp_item_lot:remove");
        return m;
    }
}
