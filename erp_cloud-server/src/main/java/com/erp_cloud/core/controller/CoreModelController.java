package com.erp_cloud.core.controller;

import com.erp_cloud.common.result.Result;
import com.erp_cloud.core.service.CoreModelService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

/**
 * 核心业务闭环模型接口（对应 V1_0 / V1_1 重建的 57 张规范表）。
 */
@Tag(name = "核心业务闭环模型")
@RestController
@RequestMapping("/core")
public class CoreModelController {

    private final CoreModelService service;

    public CoreModelController(CoreModelService service) {
        this.service = service;
    }

    @Operation(summary = "核心模型概览：表清单与约束统计")
    @GetMapping("/overview")
    public Result<Map<String, Object>> overview() {
        return Result.ok(service.overview());
    }

    @Operation(summary = "七域关联数据：master/p2p/o2c/inv/prod/gl/hr")
    @GetMapping("/domain/{domain}")
    public Result<Map<String, Object>> domain(@PathVariable String domain) {
        return Result.ok(service.domain(domain));
    }

    @Operation(summary = "数据库级对账校验")
    @GetMapping("/reconcile")
    public Result<Map<String, Object>> reconcile() {
        return Result.ok(service.reconcile());
    }
}
