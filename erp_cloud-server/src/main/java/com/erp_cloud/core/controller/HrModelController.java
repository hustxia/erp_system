package com.erp_cloud.core.controller;

import com.erp_cloud.common.result.Result;
import com.erp_cloud.core.service.HrModelService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

/**
 * 人力资源重新设计模型接口（V1_2 规范化 22 张表）。
 */
@Tag(name = "人力资源模型")
@RestController
@RequestMapping("/core/hr")
public class HrModelController {

    private final HrModelService service;

    public HrModelController(HrModelService service) {
        this.service = service;
    }

    @Operation(summary = "HR 模型概览与字段重复率统计")
    @GetMapping("/overview")
    public Result<Map<String, Object>> overview() {
        return Result.ok(service.overview());
    }

    @Operation(summary = "HR 全业务分块关联查询")
    @GetMapping("/domain")
    public Result<Map<String, Object>> domain() {
        return Result.ok(service.domain());
    }

    @Operation(summary = "HR 专项对账校验")
    @GetMapping("/reconcile")
    public Result<Map<String, Object>> reconcile() {
        return Result.ok(service.reconcile());
    }
}
