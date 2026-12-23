package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArBadDebtWriteoff 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_bad_debt_writeoff:*）。
 */
@Component
public class ErpArBadDebtWriteoffApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_bad_debt_writeoff/page", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/tree", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/options", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/bind-values", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/{id}", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/{id}/with-children", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("POST /erp_ar_bad_debt_writeoff/export", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/import-template", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("GET /erp_ar_bad_debt_writeoff/import/failed", "erp_cloud_erp_ar_bad_debt_writeoff:list");
        m.put("POST /erp_ar_bad_debt_writeoff", "erp_cloud_erp_ar_bad_debt_writeoff:add");
        m.put("PUT /erp_ar_bad_debt_writeoff", "erp_cloud_erp_ar_bad_debt_writeoff:edit");
        m.put("POST /erp_ar_bad_debt_writeoff/import", "erp_cloud_erp_ar_bad_debt_writeoff:add");
        m.put("POST /erp_ar_bad_debt_writeoff/save-with-children", "erp_cloud_erp_ar_bad_debt_writeoff:edit");
        m.put("DELETE /erp_ar_bad_debt_writeoff/{id}", "erp_cloud_erp_ar_bad_debt_writeoff:remove");
        return m;
    }
}
