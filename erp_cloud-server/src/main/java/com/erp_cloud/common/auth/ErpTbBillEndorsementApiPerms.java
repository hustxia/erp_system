package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBillEndorsement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bill_endorsement:*）。
 */
@Component
public class ErpTbBillEndorsementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bill_endorsement/page", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/tree", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/options", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/bind-values", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/{id}", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/{id}/with-children", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("POST /erp_tb_bill_endorsement/export", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/import-template", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("GET /erp_tb_bill_endorsement/import/failed", "erp_cloud_erp_tb_bill_endorsement:list");
        m.put("POST /erp_tb_bill_endorsement", "erp_cloud_erp_tb_bill_endorsement:add");
        m.put("PUT /erp_tb_bill_endorsement", "erp_cloud_erp_tb_bill_endorsement:edit");
        m.put("POST /erp_tb_bill_endorsement/import", "erp_cloud_erp_tb_bill_endorsement:add");
        m.put("POST /erp_tb_bill_endorsement/save-with-children", "erp_cloud_erp_tb_bill_endorsement:edit");
        m.put("DELETE /erp_tb_bill_endorsement/{id}", "erp_cloud_erp_tb_bill_endorsement:remove");
        return m;
    }
}
