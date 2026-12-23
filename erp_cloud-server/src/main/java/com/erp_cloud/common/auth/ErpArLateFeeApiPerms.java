package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArLateFee 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_late_fee:*）。
 */
@Component
public class ErpArLateFeeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_late_fee/page", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/tree", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/options", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/bind-values", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/{id}", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/{id}/with-children", "erp_cloud_erp_ar_late_fee:list");
        m.put("POST /erp_ar_late_fee/export", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/import-template", "erp_cloud_erp_ar_late_fee:list");
        m.put("GET /erp_ar_late_fee/import/failed", "erp_cloud_erp_ar_late_fee:list");
        m.put("POST /erp_ar_late_fee", "erp_cloud_erp_ar_late_fee:add");
        m.put("PUT /erp_ar_late_fee", "erp_cloud_erp_ar_late_fee:edit");
        m.put("POST /erp_ar_late_fee/import", "erp_cloud_erp_ar_late_fee:add");
        m.put("POST /erp_ar_late_fee/save-with-children", "erp_cloud_erp_ar_late_fee:edit");
        m.put("DELETE /erp_ar_late_fee/{id}", "erp_cloud_erp_ar_late_fee:remove");
        return m;
    }
}
