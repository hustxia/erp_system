package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrOffer 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_offer:*）。
 */
@Component
public class ErpHrOfferApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_offer/page", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/tree", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/options", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/bind-values", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/{id}", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/{id}/with-children", "erp_cloud_erp_hr_offer:list");
        m.put("POST /erp_hr_offer/export", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/import-template", "erp_cloud_erp_hr_offer:list");
        m.put("GET /erp_hr_offer/import/failed", "erp_cloud_erp_hr_offer:list");
        m.put("POST /erp_hr_offer", "erp_cloud_erp_hr_offer:add");
        m.put("PUT /erp_hr_offer", "erp_cloud_erp_hr_offer:edit");
        m.put("POST /erp_hr_offer/import", "erp_cloud_erp_hr_offer:add");
        m.put("POST /erp_hr_offer/save-with-children", "erp_cloud_erp_hr_offer:edit");
        m.put("DELETE /erp_hr_offer/{id}", "erp_cloud_erp_hr_offer:remove");
        return m;
    }
}
