package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsRfid 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_rfid:*）。
 */
@Component
public class ErpWmsRfidApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_rfid/page", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/tree", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/options", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/bind-values", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/{id}", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/{id}/with-children", "erp_cloud_erp_wms_rfid:list");
        m.put("POST /erp_wms_rfid/export", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/import-template", "erp_cloud_erp_wms_rfid:list");
        m.put("GET /erp_wms_rfid/import/failed", "erp_cloud_erp_wms_rfid:list");
        m.put("POST /erp_wms_rfid", "erp_cloud_erp_wms_rfid:add");
        m.put("PUT /erp_wms_rfid", "erp_cloud_erp_wms_rfid:edit");
        m.put("POST /erp_wms_rfid/import", "erp_cloud_erp_wms_rfid:add");
        m.put("POST /erp_wms_rfid/save-with-children", "erp_cloud_erp_wms_rfid:edit");
        m.put("DELETE /erp_wms_rfid/{id}", "erp_cloud_erp_wms_rfid:remove");
        return m;
    }
}
