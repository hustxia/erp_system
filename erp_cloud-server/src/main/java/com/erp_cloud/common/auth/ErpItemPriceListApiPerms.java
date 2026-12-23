package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemPriceList 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_price_list:*）。
 */
@Component
public class ErpItemPriceListApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_price_list/page", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/tree", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/options", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/bind-values", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/{id}", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/{id}/with-children", "erp_cloud_erp_item_price_list:list");
        m.put("POST /erp_item_price_list/export", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/import-template", "erp_cloud_erp_item_price_list:list");
        m.put("GET /erp_item_price_list/import/failed", "erp_cloud_erp_item_price_list:list");
        m.put("POST /erp_item_price_list", "erp_cloud_erp_item_price_list:add");
        m.put("PUT /erp_item_price_list", "erp_cloud_erp_item_price_list:edit");
        m.put("POST /erp_item_price_list/import", "erp_cloud_erp_item_price_list:add");
        m.put("POST /erp_item_price_list/save-with-children", "erp_cloud_erp_item_price_list:edit");
        m.put("DELETE /erp_item_price_list/{id}", "erp_cloud_erp_item_price_list:remove");
        return m;
    }
}
