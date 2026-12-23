package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrExpense 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_expense:*）。
 */
@Component
public class ErpHrExpenseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_expense/page", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/tree", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/options", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/bind-values", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/{id}", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/{id}/with-children", "erp_cloud_erp_hr_expense:list");
        m.put("POST /erp_hr_expense/export", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/import-template", "erp_cloud_erp_hr_expense:list");
        m.put("GET /erp_hr_expense/import/failed", "erp_cloud_erp_hr_expense:list");
        m.put("POST /erp_hr_expense", "erp_cloud_erp_hr_expense:add");
        m.put("PUT /erp_hr_expense", "erp_cloud_erp_hr_expense:edit");
        m.put("POST /erp_hr_expense/import", "erp_cloud_erp_hr_expense:add");
        m.put("POST /erp_hr_expense/save-with-children", "erp_cloud_erp_hr_expense:edit");
        m.put("DELETE /erp_hr_expense/{id}", "erp_cloud_erp_hr_expense:remove");
        return m;
    }
}
