package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBankBranch 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bank_branch:*）。
 */
@Component
public class ErpBankBranchApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bank_branch/page", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/tree", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/options", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/bind-values", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/{id}", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/{id}/with-children", "erp_cloud_erp_bank_branch:list");
        m.put("POST /erp_bank_branch/export", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/import-template", "erp_cloud_erp_bank_branch:list");
        m.put("GET /erp_bank_branch/import/failed", "erp_cloud_erp_bank_branch:list");
        m.put("POST /erp_bank_branch", "erp_cloud_erp_bank_branch:add");
        m.put("PUT /erp_bank_branch", "erp_cloud_erp_bank_branch:edit");
        m.put("POST /erp_bank_branch/import", "erp_cloud_erp_bank_branch:add");
        m.put("POST /erp_bank_branch/save-with-children", "erp_cloud_erp_bank_branch:edit");
        m.put("DELETE /erp_bank_branch/{id}", "erp_cloud_erp_bank_branch:remove");
        return m;
    }
}
