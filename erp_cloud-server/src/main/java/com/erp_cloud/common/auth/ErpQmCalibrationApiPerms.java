package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmCalibration 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_calibration:*）。
 */
@Component
public class ErpQmCalibrationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_calibration/page", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/tree", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/options", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/bind-values", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/{id}", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/{id}/with-children", "erp_cloud_erp_qm_calibration:list");
        m.put("POST /erp_qm_calibration/export", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/import-template", "erp_cloud_erp_qm_calibration:list");
        m.put("GET /erp_qm_calibration/import/failed", "erp_cloud_erp_qm_calibration:list");
        m.put("POST /erp_qm_calibration", "erp_cloud_erp_qm_calibration:add");
        m.put("PUT /erp_qm_calibration", "erp_cloud_erp_qm_calibration:edit");
        m.put("POST /erp_qm_calibration/import", "erp_cloud_erp_qm_calibration:add");
        m.put("POST /erp_qm_calibration/save-with-children", "erp_cloud_erp_qm_calibration:edit");
        m.put("DELETE /erp_qm_calibration/{id}", "erp_cloud_erp_qm_calibration:remove");
        return m;
    }
}
