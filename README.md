# 智企云 ERP（erp_system）

**1000 张表 · 985 个业务页面 · 7 大子系统 × 每系统 10 个一级菜单 · Java 21 + Spring Boot 3 + Vue 3 + MySQL 8 全栈开源 ERP 参考实现**

[![Java 21](https://img.shields.io/badge/Java-21-orange?logo=openjdk)](https://openjdk.org/) [![Spring Boot 3.2.5](https://img.shields.io/badge/Spring%20Boot-3.2.5-6DB33F?logo=springboot)](https://spring.io/projects/spring-boot) [![Vue 3](https://img.shields.io/badge/Vue-3.4-42B883?logo=vuedotjs)](https://vuejs.org/) [![Element Plus](https://img.shields.io/badge/Element%20Plus-2.7-409EFF?logo=elementplus)](https://element-plus.org/) [![MySQL 8.0](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql)](https://www.mysql.com/) [![MyBatis-Plus](https://img.shields.io/badge/MyBatis--Plus-Spring%20Boot%203-blue)](https://baomidou.com/) [![License: MIT](https://img.shields.io/badge/License-MIT-blue)](LICENSE)

> **English**: An open-source full-stack ERP reference implementation with 1,000 database tables, 985 generated business pages across 23 domains, built with Java 21, Spring Boot 3, MyBatis-Plus, Vue 3, Element Plus and MySQL 8. Suitable for ERP architecture study, business-domain catalog design, CRUD code generation reference and full-stack project scaffolding.

<!-- 搜索关键词：开源ERP ERP系统 Java ERP Spring Boot 3 Vue 3 进销存 采购管理 销售管理 库存管理 WMS MES MRP BOM 财务总账 应收应付 人力资源管理 全栈项目 毕业设计 Java源码 企业资源计划 数据库建模 1000张表 open source ERP spring boot vue3 mysql full stack graduation project -->

---

## 为什么关注这个项目

| 你正在找什么               | 本项目能提供的价值                                                           |
| -------------------- | ------------------------------------------------------------------- |
| **ERP 系统功能全景**       | 7 大子系统、70 个一级菜单、985 个二级功能页面，左侧一级菜单触发右侧滑入二级菜单并联动内容                   |
| **全栈代码生成实践**         | 985 组 Entity / Mapper / Service / Controller 与对应 Vue 页面，结构统一，便于批量改造 |
| **Java + Vue 后台脚手架** | 统一返回体、全局异常、分页、雪花 ID、审计填充、RBAC 菜单、验证码登录与会话治理                         |
| **ERP 数据库建模对照**      | 提供 1000 张表的完整 DDL 与初始化数据，可作为领域划分与字段梳理的对照样本                          |
| **二次开发起点**           | 前后端分离、模块清晰、接口文档开箱即用，可快速按企业实际流程裁剪                                    |

**适用定位**：ERP 功能蓝图参考、全栈脚手架学习、代码生成产物研究、原型验证。  
**生产提示**：当前版本定位于**功能覆盖型原型**，演示数据由规则生成；核心采购、库存、会计凭证等模型仍需按真实业务闭环重构后，方可用于正式财务记账与库存核算。

---

## 界面预览

| 登录页                            | 工作台首页                              |
| ------------------------------ | ---------------------------------- |
| ![登录页](docs/images/01-登录页.png) | ![工作台首页](docs/images/02-工作台首页.png) |

| 供应商档案（外键名称联动）                          | 修改密码                               |
| -------------------------------------- | ---------------------------------- |
| ![供应商档案](docs/images/03-供应商档案-新皮肤.png) | ![修改密码](docs/images/04-修改密码弹窗.png) |

| 二级菜单右侧滑入                             | 二级菜单点击联动内容                           |
| ------------------------------------ | ------------------------------------ |
| ![二级菜单滑入](docs/images/05-二级菜单滑入.png) | ![二级菜单联动](docs/images/06-二级菜单联动.png) |

| 核心业务闭环模型（8/8 对账通过）                      | 人力资源模型（重复率 80%→13.86%）                      |
| --------------------------------------- | ------------------------------------------- |
| ![核心闭环模型](docs/images/01-核心闭环模型-对账.png) | ![人力资源模型](docs/images/01-人力资源模型-对账与重复率.png) |

---

## 功能覆盖

系统按 **7 大子系统 × 10 个一级菜单 × 985 个二级功能页面** 组织：

- **顶部一级系统栏**：7 大子系统一键切换，左侧 10 个一级菜单与右侧内容同步联动。
- **左侧一级菜单**：每个子系统规划 10 个一级菜单，展示中文名称、图标与二级菜单数量。
- **右侧滑入二级菜单**：点击一级菜单后，二级菜单面板从右侧平滑滑入（带搜索与遮罩），点击任一二级菜单即联动右侧业务页面与面包屑。

| 子系统   | 10 个一级菜单                                                                                 | 二级页面数 |
| ----- | ---------------------------------------------------------------------------------------- | ----- |
| 主数据管理 | 组织架构建档、基础资料与日历、编码与系统配置、权限与审批配置、仓库与储位主数据、物料核心档案、物料属性与规则、产品与配方档案、物料合规与变更、客商主数据             | 130   |
| 采购供应链 | 采购申请与计划、寻源询价与比价、采购合同管理、采购订单管理、送货与采购收货、采购退货与索赔、采购质检、采购发票与结算、采购价格与供应商、采购监控与分析              | 50    |
| 销售与客户 | 销售报价与合同、销售订单管理、发货与发运、销售退货与发票、销售价格与促销、销售目标与绩效、客户与线索管理、商机与营销活动、客户服务与投诉、客户合同与报表             | 95    |
| 库存与物流 | 入库与收料、出库与发料、即时库存与台账、调拨与移库、盘点与库存调整、批次与序列号追溯、库存控制与预警、库存成本与报表、仓储作业管理、物流运输与结算                | 90    |
| 生产制造  | 主计划与需求预测、MRP 运算与供需、产能排程与下达、BOM 与配置管理、工艺路线与资源、生产工单与派工、报工入库与工时、车间异常与成本、质量检验与不良处置、质量体系与设备管理 | 210   |
| 财务与成本 | 会计科目与账簿、会计凭证与结账、财务报表与预算、税务与财务审计、应收管理、应付管理、固定资产、资金与银行、成本核算与计价、成本差异与分析                     | 245   |
| 人力与协同 | 员工与组织人事、考勤与假期、薪资与社保、招聘与培训、绩效与员工关系、协同办公与文档、审批与流程引擎、报表与仪表盘、指标体系与分析、系统权限与安全                 | 165   |

| 业务板块         | 覆盖内容                                  |
| ------------ | ------------------------------------- |
| 组织与基础数据      | 公司、组织架构、部门、岗位、币种、业务日历、物料、单位、仓库、客商     |
| 采购 P2P       | 采购申请、询报价、采购订单、收货、退供、发票、应付、付款、核销、供应商评估 |
| 销售 O2C       | 销售报价、销售订单、发货、退货、开票、应收、收款、信用控制、客户价格    |
| 库存与仓储 WMS    | 即时库存、出入库、调拨、盘点、批次/序列号、库存预占、安全库存、库存事务  |
| 生产制造 MES/MRP | BOM、主生产计划、MRP、生产工单、领料、报工、质检、设备、工艺路线   |
| 财务总账 FMS     | 会计科目、会计期间、凭证、账簿、结账、应收应付、固定资产、资金、成本    |
| 人力与协同        | 员工、考勤、薪资、绩效、招聘、CRM、OA 审批、消息、附件、审计日志   |
| 分析与基础能力      | BI 报表、统计看板、数据字典、流程定义、权限菜单、登录会话        |

> 页面数量为代码生成规模，不代表每个模块均已具备生产级业务规则；详见下方「当前状态与演进方向」。

---

## 技术栈

| 层次   | 技术                                                                                           |
| ---- | -------------------------------------------------------------------------------------------- |
| 后端   | Java 21、Spring Boot 3.2.5、Spring Validation、MyBatis-Plus、Springdoc OpenAPI、BCrypt、Apache POI |
| 前端   | Vue 3.4、Vite 5、Element Plus 2.7、Vue Router 4、Vuex 4、Axios                                    |
| 数据库  | MySQL 8.0（utf8mb4）、InnoDB                                                                    |
| 工程能力 | 统一返回体、全局异常处理、分页插件、雪花 ID 序列化、审计字段自动填充、接口文档                                                    |

---

## 快速启动

### 1. 初始化数据库

要求 MySQL 8.0+，创建数据库并执行 `erp_cloud-server/db/` 下的脚本：

```bash
mysql -uroot -p < erp_cloud-server/db/init_tables.sql
mysql -uroot -p erp_cloud < erp_cloud-server/db/dict.sql
mysql -uroot -p erp_cloud < erp_cloud-server/db/init_menu.sql
mysql -uroot -p erp_cloud < erp_cloud-server/db/init_sys_flow.sql
mysql -uroot -p erp_cloud < erp_cloud-server/db/init_sys_user.sql
mysql -uroot -p erp_cloud < erp_cloud-server/db/init_seed.sql
```

默认管理员账号见 `erp_cloud-server/db/init_sys_user.sql`：`admin / admin123`。**生产环境请立即改密并禁用演示账号。**

### 2. 配置数据库连接

```bash
cp erp_cloud-server/src/main/resources/application-local.yml.example \
   erp_cloud-server/src/main/resources/application-local.yml
```

编辑 `application-local.yml`，填写本机数据库密码；也可通过环境变量 `DB_URL`、`DB_USERNAME`、`DB_PASSWORD` 覆盖。

### 3. 启动后端

```bash
cd erp_cloud-server
mvn -DskipTests package
java -jar target/erp_cloud-server.jar
```

- 后端端口：`8140`
- 接口文档：<http://127.0.0.1:8140/swagger-ui.html>

### 4. 启动前端

```bash
cd erp_cloud-web
npm install
npm run dev
```

- 前端地址：<http://127.0.0.1:9040>
- `/dev-api` 已代理至 `http://127.0.0.1:8140`
- 前端生产构建：`NODE_OPTIONS=--max-old-space-size=6144 npm run build`（985 页面全量打包，建议 ≥6GB 堆上限）

---

## 目录结构

```text
erp_system/
├── erp_cloud-server/          # Spring Boot 3 后端
│   ├── db/                    # 建表、菜单、字典、流程、用户与演示数据 SQL
│   │   └── migration/         # V1_0/V1_1 核心闭环模型与数据、V1_2/V1_3 HR 重新设计与数据
│   └── src/main/java/com/erp_cloud/
│       ├── common/            # 认证、统一返回、异常、分页、审计等基础能力
│       ├── core/              # 76 个规范核心实体 + CoreModelService / HrModelService / Controller
│       ├── entity/            # 985 个原型实体
│       ├── mapper/            # MyBatis-Plus Mapper（含 mapper/core 核心模型）
│       ├── service/           # 业务服务
│       └── controller/        # 985 个 REST 控制器与 /options 外键检索接口
├── erp_cloud-web/             # Vue 3 + Element Plus 前端
│   ├── src/api/               # 接口封装
│   ├── src/config/            # 7 大子系统映射与核心模型字段中文标签
│   ├── src/router/            # 23 域、985 页面路由
│   ├── src/layout/            # 顶部系统切换栏、后台布局与侧边栏
│   └── src/views/             # 985 个业务页面
└── docs/images/               # 项目真实界面截图
```

---

## 核心业务闭环模型（按审查报告重建）

依据《ERP 表结构业务合规性审查报告》第 10 章与 V1_2 人力资源重新设计，在不破坏原有 1010 张演示表与 985 个页面的前提下，建成 **76 张规范核心表**（V1_0 54 张业务表 + V1_2 22 张 HR 规范表），形成可核对的真实业务闭环：

| 闭环               | 覆盖表与规则                                                                                                                                                                                                                     |
| ---------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 公共主数据            | `company` / `org` / `gl_book` / `uom` / `currency` / `material` / `partner` / `warehouse` / `gl_account` / `gl_period`，统一编码唯一约束与状态枚举                                                                                       |
| 采购 P2P           | `purchase_request` → `purchase_order` → `purchase_receipt` → `ap_invoice` → `ap_payment`，行级来源追溯与累计收货/开票/结算数量                                                                                                               |
| 销售 O2C           | `sales_order` → `sales_delivery` → `ar_invoice` → `ar_receipt`，信用检查与累计发货/开票/收款数量                                                                                                                                           |
| 库存与仓储            | `inv_transaction` 不可变事务（方向/批次/来源/幂等键）+ `inv_stock` 余额快照 + 预占/盘点                                                                                                                                                            |
| 生产制造             | `bom` / `bom_item` / `work_order` / `work_report` / `material_issue`，BOM 版本、损耗率与领退料                                                                                                                                        |
| 财务总账             | `gl_voucher` / `gl_voucher_item` / `gl_voucher_item_aux` / `gl_account_balance`，借贷平衡与借贷互斥 CHECK、过账状态机                                                                                                                      |
| 人力与薪资（V1_2 重新设计） | `hr_person`/`hr_employee` 身份与雇佣分离，`hr_dict` + `hr_salary_item` 配置化，`hr_employment_event`/`hr_time_request` 事件流水，`hr_payroll_entry` 项目化明细 → `hr_payroll_summary` → `hr_payroll_batch` → `hr_cost_allocation` + `gl_voucher` |

数据库级规则：**56 个物理外键、125 个 CHECK 约束**，统一雪花 ID、审计字段与 `decimal(18,4)/(18,6)/(18,8)/(5,2)` 金额数量精度。

对应输出：

- 迁移脚本：`V1_0__core_business_model.sql`（建表）、`V1_1__core_model_seed.sql`（可对账闭环数据）、`V1_2__hr_model_redesign.sql`（HR 重新设计，取代旧 `employee/payroll_batch/payroll_item`）、`V1_3__hr_model_seed.sql`（115 行可对账 HR 数据）  
  |  |  |  |  
  | --- | --- | --- |
- 后端代码：`com.erp_cloud.core.entity`（76 个实体）、`com.erp_cloud.mapper.core`（76 个 Mapper）、`CoreModelService` / `CoreModelController`、`HrModelService` / `HrModelController`（`/core/hr/overview|domain|reconcile`）
- 前端页面：`src/views/core/index.vue`（左侧「核心闭环模型」入口，七域关联查询 + 8 项对账）、`src/views/core/hr.vue`（左侧「人力资源模型」入口，重复率对比 + 5 项 HR 对账 + 22 表清单）

### 人力资源模型降重（V1_2）

原 50 张 `erp_hr_*` 演示表每张 24 列且仅 4 种字段模板，40 张表完全同构，模板列占比 **80.0%**（960/1200）。重新设计后复用 `org / gl_account / gl_period / gl_voucher / currency` 核心主数据，以自然人/雇佣分离、字典与薪资项目配置化、事件流水、项目化薪资明细替代模板复制：**22 张 HR 规范表 / 320 列 / 41 外键 / 49 CHECK**，业务字段重复率降至 **13.86%**（仅必要关联外键），新增薪资项目、假期类型、异动类型零 DDL。设计细节见 [人力资源模型重新设计说明书](docs/人力资源模型重新设计.md)。

## 已完成验证

- 前端 `npm run build` 与后端 `mvn clean package` 通过。
- 验证码登录、路由守卫、会话校验、修改密码与退出清理验证通过。
- 工作台 8 项实时 KPI、23 个业务域菜单与外键中文名称联动验证通过。
- 7 大子系统 × 每系统 10 个一级菜单、二级菜单右侧滑入（translateX 320→0）与内容/面包屑联动验证通过（console 错误 0）。
- 8 个核心页面（公司、物料、供应商、采购订单、销售订单、即时库存、生产工单、会计凭证）端到端抽查：每页 10 行数据，业务异常、页面报错与控制台错误均为 0。
- 核心闭环模型：76 张表 / 56 外键 / 125 CHECK 落地，P2P/O2C 金额链、凭证借贷平衡、库存事务与余额一致、主从完整性与幂等防重、HR 项目明细→汇总→批次与成本分摊 **8/8 对账通过**；七域关联页面与中文列头联动验证通过（console 错误 0）。
- 人力资源模型：`/core/hr` 页面重复率对比 80.00% → 13.86%，HR 专项 **5/5 对账通过**，22 张表清单与 6 个业务分块、中文列头联动正常（console 错误 0）。

## 当前状态与演进方向

为了让使用者准确判断项目边界，这里明确说明当前版本的工程状态：

- **优势**：业务域覆盖广、代码结构统一、前后端可运行；核心 P2P/O2C/库存/生产/总账/薪资已按审查报告重建为带物理外键与数据库级规则的可对账闭环模型。
- **已知限制**：原有 1010 张演示表（含 50 张 `erp_hr_*`）仍保留通用字段模板，仅用于功能目录与原型演示；新核心模型与 HR 模型尚未接入业务单据的写入事务与权限矩阵，生产上线前需补充单据状态机服务、并发控制、自动化测试与设备/质量/资产/成本等扩展域字典。
- **演进原则**：以新核心闭环模型为业务真源，逐步将原演示页面迁移到规范表，以真实业务单据流和不可变事务为准，而不是继续在旧表上堆积通用字段。

---

## 关键词 / Topics

`ERP` `企业资源计划` `开源ERP` `进销存` `ERP系统` `Java ERP` `Spring Boot 3` `Vue 3` `Element Plus` `MyBatis-Plus` `MySQL` `全栈项目` `采购管理` `销售管理` `库存管理` `WMS` `MES` `MRP` `BOM` `财务总账` `应收应付` `CRM` `OA` `管理信息系统` `CodeGen` `代码生成器`

---

## 技术复盘

- [从 1000 张演示表到 76 张核心闭环表](docs/复盘-从1000张演示表到76张核心闭环表.md)：建模返工实录，含库存事务、借贷平衡与 P2P 行级追溯的关键 DDL
- [HR 模型字段重复率从 80% 降到 13.86%](docs/复盘-HR模型字段重复率80%到13.86%.md)：自然人/雇佣分离、字典驱动与薪资列转行

## 相关项目

- [Majiang CodeGen](https://github.com/hustxia/majiang-codegen)：DDL → 可运行前后端系统的代码生成器，本工程由其生成。

## 参与贡献

欢迎提交 Issue 反馈具体业务域的字段缺口、约束问题与流程缺陷；提交 PR 时请说明对应的业务单据流、字段口径与验证方式。贡献规范见 [CONTRIBUTING](.github/CONTRIBUTING.md)。

如果这个项目对你有帮助，欢迎点个 **Star ⭐** 或 Fork，也欢迎围绕具体业务域一起完善。

> 许可证：[MIT License](LICENSE)，可用于学习研究与二次开发，请保留署名。

---

<!-- TRAFFIC-BOOST:START -->

## 相关项目与全仓导航

| 分组 | 仓库 |
|---|---|
| 代码生成器 | [majiang-codegen](https://github.com/hustxia/majiang-codegen) · [majiang-codegen-mcp](https://github.com/hustxia/majiang-codegen-mcp) · [codegen-from-scratch](https://github.com/hustxia/codegen-from-scratch) |
| 行业系统 | [erp_system](https://github.com/hustxia/erp_system) · [supplier_procurement](https://github.com/hustxia/supplier_procurement) · [hotel](https://github.com/hustxia/hotel) · [village_affairs](https://github.com/hustxia/village_affairs) · [property_management](https://github.com/hustxia/property_management) · [wms_warehouse-cloud](https://github.com/hustxia/wms_warehouse-cloud) |
| 开源中文书 | [Anti-fraud-Guide](https://github.com/hustxia/Anti-fraud-Guide) · [love-studies](https://github.com/hustxia/love-studies) · [life-stop-loss-handbook](https://github.com/hustxia/life-stop-loss-handbook) |

> 全部 16 个仓库导航见作者主页：<https://github.com/hustxia> · 参与贡献见 [CONTRIBUTING](.github/CONTRIBUTING.md)
<!-- TRAFFIC-BOOST:END -->
