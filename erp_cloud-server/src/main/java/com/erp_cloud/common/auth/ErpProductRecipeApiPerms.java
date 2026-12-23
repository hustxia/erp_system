package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductRecipe 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_recipe:*）。
 */
@Component
public class ErpProductRecipeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_recipe/page", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/tree", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/options", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/bind-values", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/{id}", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/{id}/with-children", "erp_cloud_erp_product_recipe:list");
        m.put("POST /erp_product_recipe/export", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/import-template", "erp_cloud_erp_product_recipe:list");
        m.put("GET /erp_product_recipe/import/failed", "erp_cloud_erp_product_recipe:list");
        m.put("POST /erp_product_recipe", "erp_cloud_erp_product_recipe:add");
        m.put("PUT /erp_product_recipe", "erp_cloud_erp_product_recipe:edit");
        m.put("POST /erp_product_recipe/import", "erp_cloud_erp_product_recipe:add");
        m.put("POST /erp_product_recipe/save-with-children", "erp_cloud_erp_product_recipe:edit");
        m.put("DELETE /erp_product_recipe/{id}", "erp_cloud_erp_product_recipe:remove");
        return m;
    }
}
