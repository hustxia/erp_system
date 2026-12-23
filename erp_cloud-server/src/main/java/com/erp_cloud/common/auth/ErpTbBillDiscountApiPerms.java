package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBillDiscount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bill_discount:*）。
 */
@Component
public class ErpTbBillDiscountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bill_discount/page", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/tree", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/options", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/bind-values", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/{id}", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/{id}/with-children", "erp_cloud_erp_tb_bill_discount:list");
        m.put("POST /erp_tb_bill_discount/export", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/import-template", "erp_cloud_erp_tb_bill_discount:list");
        m.put("GET /erp_tb_bill_discount/import/failed", "erp_cloud_erp_tb_bill_discount:list");
        m.put("POST /erp_tb_bill_discount", "erp_cloud_erp_tb_bill_discount:add");
        m.put("PUT /erp_tb_bill_discount", "erp_cloud_erp_tb_bill_discount:edit");
        m.put("POST /erp_tb_bill_discount/import", "erp_cloud_erp_tb_bill_discount:add");
        m.put("POST /erp_tb_bill_discount/save-with-children", "erp_cloud_erp_tb_bill_discount:edit");
        m.put("DELETE /erp_tb_bill_discount/{id}", "erp_cloud_erp_tb_bill_discount:remove");
        return m;
    }
}
