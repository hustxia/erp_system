# 智企云 ERP（erp_system）

**1000 张表 · 985 个业务页面 · 23 个业务域 · Java 21 + Spring Boot 3 + Vue 3 + MySQL 8 全栈开源 ERP 参考实现**

[![Java 21](https://img.shields.io/badge/Java-21-orange?logo=openjdk)](https://openjdk.org/)
[![Spring Boot 3.2.5](https://img.shields.io/badge/Spring%20Boot-3.2.5-6DB33F?logo=springboot)](https://spring.io/projects/spring-boot)
[![Vue 3](https://img.shields.io/badge/Vue-3.4-42B883?logo=vuedotjs)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element%20Plus-2.7-409EFF?logo=elementplus)](https://element-plus.org/)
[![MySQL 8.0](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql)](https://www.mysql.com/)
[![MyBatis-Plus](https://img.shields.io/badge/MyBatis--Plus-Spring%20Boot%203-blue)](https://baomidou.com/)

> **English**: An open-source full-stack ERP reference implementation with 1,000 database tables, 985 generated business pages across 23 domains, built with Java 21, Spring Boot 3, MyBatis-Plus, Vue 3, Element Plus and MySQL 8. Suitable for ERP architecture study, business-domain catalog design, CRUD code generation reference and full-stack project scaffolding.

---

## 为什么关注这个项目

| 你正在找什么 | 本项目能提供的价值 |
|---|---|
| **ERP 系统功能全景** | 23 个业务域、985 个功能页面，覆盖从主数据到采购、销售、库存、生产、财务、人事的完整目录 |
| **全栈代码生成实践** | 985 组 Entity / Mapper / Service / Controller 与对应 Vue 页面，结构统一，便于批量改造 |
| **Java + Vue 后台脚手架** | 统一返回体、全局异常、分页、雪花 ID、审计填充、RBAC 菜单、验证码登录与会话治理 |
| **ERP 数据库建模对照** | 提供 1000 张表的完整 DDL 与初始化数据，可作为领域划分与字段梳理的对照样本 |
| **二次开发起点** | 前后端分离、模块清晰、接口文档开箱即用，可快速按企业实际流程裁剪 |

**适用定位**：ERP 功能蓝图参考、全栈脚手架学习、代码生成产物研究、原型验证。  
**生产提示**：当前版本定位于**功能覆盖型原型**，演示数据由规则生成；核心采购、库存、会计凭证等模型仍需按真实业务闭环重构后，方可用于正式财务记账与库存核算。

---

## 界面预览

| 登录页 | 工作台首页 |
|---|---|
| ![登录页](docs/images/01-登录页.png) | ![工作台首页](docs/images/02-工作台首页.png) |

| 供应商档案（外键名称联动） | 修改密码 |
|---|---|
| ![供应商档案](docs/images/03-供应商档案-新皮肤.png) | ![修改密码](docs/images/04-修改密码弹窗.png) |

---

## 功能覆盖

系统路由按 **23 个业务域** 分组，菜单与路由使用同一套三级结构：`系统 → 业务域 → 页面`。

| 业务板块 | 覆盖内容 |
|---|---|
| 组织与基础数据 | 公司、组织架构、部门、岗位、币种、业务日历、物料、单位、仓库、客商 |
| 采购 P2P | 采购申请、询报价、采购订单、收货、退供、发票、应付、付款、核销、供应商评估 |
| 销售 O2C | 销售报价、销售订单、发货、退货、开票、应收、收款、信用控制、客户价格 |
| 库存与仓储 WMS | 即时库存、出入库、调拨、盘点、批次/序列号、库存预占、安全库存、库存事务 |
| 生产制造 MES/MRP | BOM、主生产计划、MRP、生产工单、领料、报工、质检、设备、工艺路线 |
| 财务总账 FMS | 会计科目、会计期间、凭证、账簿、结账、应收应付、固定资产、资金、成本 |
| 人力与协同 | 员工、考勤、薪资、绩效、招聘、CRM、OA 审批、消息、附件、审计日志 |
| 分析与基础能力 | BI 报表、统计看板、数据字典、流程定义、权限菜单、登录会话 |

> 页面数量为代码生成规模，不代表每个模块均已具备生产级业务规则；详见下方「当前状态与演进方向」。

---

## 技术栈

| 层次 | 技术 |
|---|---|
| 后端 | Java 21、Spring Boot 3.2.5、Spring Validation、MyBatis-Plus、Springdoc OpenAPI、BCrypt、Apache POI |
| 前端 | Vue 3.4、Vite 5、Element Plus 2.7、Vue Router 4、Vuex 4、Axios |
| 数据库 | MySQL 8.0（utf8mb4）、InnoDB |
| 工程能力 | 统一返回体、全局异常处理、分页插件、雪花 ID 序列化、审计字段自动填充、接口文档 |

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
- 前端生产构建：`npm run build`

---

## 目录结构

```text
erp_system/
├── erp_cloud-server/          # Spring Boot 3 后端
│   ├── db/                    # 建表、菜单、字典、流程、用户与演示数据 SQL
│   └── src/main/java/com/erp_cloud/
│       ├── common/            # 认证、统一返回、异常、分页、审计等基础能力
│       ├── entity/            # 985 个实体
│       ├── mapper/            # MyBatis-Plus Mapper
│       ├── service/           # 业务服务
│       └── controller/        # 985 个 REST 控制器与 /options 外键检索接口
├── erp_cloud-web/             # Vue 3 + Element Plus 前端
│   ├── src/api/               # 接口封装
│   ├── src/router/            # 23 域、985 页面路由
│   ├── src/layout/            # 后台布局与侧边栏
│   └── src/views/             # 985 个业务页面
└── docs/images/               # 项目真实界面截图
```

---

## 已完成验证

- 前端 `npm run build` 与后端 `mvn clean package` 通过。
- 验证码登录、路由守卫、会话校验、修改密码与退出清理验证通过。
- 工作台 8 项实时 KPI、23 个业务域菜单与外键中文名称联动验证通过。
- 8 个核心页面（公司、物料、供应商、采购订单、销售订单、即时库存、生产工单、会计凭证）端到端抽查：每页 10 行数据，业务异常、页面报错与控制台错误均为 0。

## 当前状态与演进方向

为了让使用者准确判断项目边界，这里明确说明当前版本的工程状态：

- **优势**：业务域覆盖广、代码结构统一、前后端可运行、适合快速学习和裁剪。
- **已知限制**：演示数据由规则生成；部分表仍采用通用字段模板，采购/库存/总账等核心业务闭环尚未按生产级会计与库存规则完成重构；生产上线前需补充业务约束、唯一索引、外键/强一致校验、权限矩阵与自动化测试。
- **演进原则**：先主数据、再 P2P/O2C、库存事务、生产 BOM/工单，最后总账与成本核算；以真实业务单据流和不可变事务为准，而不是继续堆积通用字段。

---

## 关键词 / Topics

`ERP` `企业资源计划` `开源ERP` `进销存` `ERP系统` `Java ERP` `Spring Boot 3` `Vue 3` `Element Plus` `MyBatis-Plus` `MySQL` `全栈项目` `采购管理` `销售管理` `库存管理` `WMS` `MES` `MRP` `BOM` `财务总账` `应收应付` `CRM` `OA` `管理信息系统` `CodeGen` `代码生成器`

---

## 相关项目

- [Majiang CodeGen](https://github.com/hustxia/majiang-codegen)：DDL → 可运行前后端系统的代码生成器，本工程由其生成。

## 参与贡献

欢迎提交 Issue 反馈具体业务域的字段缺口、约束问题与流程缺陷；提交 PR 时请说明对应的业务单据流、字段口径与验证方式。

如果这个项目对你有帮助，欢迎点个 **Star ⭐** 或 Fork，也欢迎围绕具体业务域一起完善。

> 许可证：尚未在仓库中声明，使用前请与维护者确认授权方式。
