package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrAnnouncement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_announcement:*）。
 */
@Component
public class ErpHrAnnouncementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_announcement/page", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/tree", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/options", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/bind-values", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/{id}", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/{id}/with-children", "erp_cloud_erp_hr_announcement:list");
        m.put("POST /erp_hr_announcement/export", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/import-template", "erp_cloud_erp_hr_announcement:list");
        m.put("GET /erp_hr_announcement/import/failed", "erp_cloud_erp_hr_announcement:list");
        m.put("POST /erp_hr_announcement", "erp_cloud_erp_hr_announcement:add");
        m.put("PUT /erp_hr_announcement", "erp_cloud_erp_hr_announcement:edit");
        m.put("POST /erp_hr_announcement/import", "erp_cloud_erp_hr_announcement:add");
        m.put("POST /erp_hr_announcement/save-with-children", "erp_cloud_erp_hr_announcement:edit");
        m.put("DELETE /erp_hr_announcement/{id}", "erp_cloud_erp_hr_announcement:remove");
        return m;
    }
}
