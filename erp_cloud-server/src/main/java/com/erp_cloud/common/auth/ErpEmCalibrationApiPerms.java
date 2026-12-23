package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmCalibration 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_calibration:*）。
 */
@Component
public class ErpEmCalibrationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_calibration/page", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/tree", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/options", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/bind-values", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/{id}", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/{id}/with-children", "erp_cloud_erp_em_calibration:list");
        m.put("POST /erp_em_calibration/export", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/import-template", "erp_cloud_erp_em_calibration:list");
        m.put("GET /erp_em_calibration/import/failed", "erp_cloud_erp_em_calibration:list");
        m.put("POST /erp_em_calibration", "erp_cloud_erp_em_calibration:add");
        m.put("PUT /erp_em_calibration", "erp_cloud_erp_em_calibration:edit");
        m.put("POST /erp_em_calibration/import", "erp_cloud_erp_em_calibration:add");
        m.put("POST /erp_em_calibration/save-with-children", "erp_cloud_erp_em_calibration:edit");
        m.put("DELETE /erp_em_calibration/{id}", "erp_cloud_erp_em_calibration:remove");
        return m;
    }
}
