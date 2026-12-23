<template>
  <div class="home">
    <!-- 品牌欢迎横幅 -->
    <div class="welcome-banner">
      <div class="banner-left">
        <img src="/logo.svg" alt="智企云 ERP" class="banner-logo" />
        <div>
          <div class="banner-title">智企云 ERP · 企业经营工作台</div>
          <div class="banner-sub">CloudERP ｜ 贯通主数据、采购、生产、库存、销售、财务与经营分析的一体化管控平台</div>
        </div>
      </div>
      <div class="banner-right">
        <span class="banner-chip"><el-icon><Menu /></el-icon> 7 大子系统</span>
        <span class="banner-chip"><el-icon><Connection /></el-icon> 23 个业务域</span>
        <span class="banner-chip"><el-icon><User /></el-icon> {{ userName }}</span>
      </div>
    </div>

    <!-- 7 大子系统入口 -->
    <div class="section-head">
      <span class="section-bar"></span>
      <h3>7 大子系统</h3>
      <span class="section-hint">点击进入系统 · 顶部切换、左侧菜单与右侧内容自动联动</span>
    </div>
    <div class="subsystem-grid">
      <div
        v-for="sub in subsystems"
        :key="sub.id"
        class="subsystem-card"
        :style="{ '--sub-accent': sub.color }"
        :title="sub.desc"
        @click="enterSubsystem(sub)"
      >
        <div class="subsystem-icon"><el-icon><component :is="sub.icon" /></el-icon></div>
        <div class="subsystem-name">{{ sub.name }}</div>
        <div class="subsystem-meta">{{ sub.menus.length }} 个一级菜单 · {{ sub.pageCount }} 页</div>
        <div class="subsystem-en">{{ sub.en }}</div>
      </div>
    </div>

    <!-- 核心指标 -->
    <div class="section-head">
      <span class="section-bar"></span>
      <h3>核心业务概览</h3>
      <span class="section-hint">实时统计 · 数据源自业务台账</span>
    </div>
    <div class="kpi-grid">
      <div v-for="k in kpis" :key="k.table" class="kpi-card" @click="go(k.path)">
        <div class="kpi-top">
          <div class="kpi-icon" :style="{ background: k.bg, color: k.color }">
            <el-icon><component :is="k.icon" /></el-icon>
          </div>
          <span class="kpi-tag">{{ k.tag }}</span>
        </div>
        <div class="kpi-value">{{ k.count == null ? '—' : k.count }}</div>
        <div class="kpi-label">{{ k.label }}</div>
        <div class="kpi-link">进入台账 <el-icon><ArrowRight /></el-icon></div>
      </div>
    </div>

    <!-- 业务闭环 -->
    <div class="section-head">
      <span class="section-bar"></span>
      <h3>业财一体化业务闭环</h3>
      <span class="section-hint">从主数据到经营决策，全链路业财一体</span>
    </div>
    <div class="flow-card">
      <div v-for="(step, i) in flow" :key="step.title" class="flow-step" @click="go(step.path)">
        <div class="flow-num">{{ String(i + 1).padStart(2, '0') }}</div>
        <div class="flow-title">{{ step.title }}</div>
        <div class="flow-desc">{{ step.desc }}</div>
      </div>
    </div>

    <!-- 业务域导航 -->
    <div class="section-head">
      <span class="section-bar"></span>
      <h3>业务域快捷导航</h3>
      <span class="section-hint">点击直达对应业务域</span>
    </div>
    <div class="domain-grid">
      <div v-for="d in domains" :key="d.title" class="domain-card" @click="go(d.path)">
        <div class="domain-icon"><el-icon><component :is="d.icon" /></el-icon></div>
        <div class="domain-info">
          <div class="domain-title">{{ d.title }}</div>
          <div class="domain-count">{{ d.subName }} · {{ d.count }} 个功能页面</div>
        </div>
        <el-icon class="domain-arrow"><ArrowRight /></el-icon>
      </div>
    </div>
  </div>
</template>

<script>
import request, { toPageData } from '@/utils/request'
import genRoutes from '@/router/gen-routes'
import { SUBSYSTEMS, getDefaultPage } from '@/config/subsystems'

const ICONS = ['OfficeBuilding', 'House', 'Location', 'User', 'Connection', 'DataAnalysis',
  'Flag', 'Document', 'ChatDotRound', 'Wallet', 'Tree', 'Setting']

// gen-routes.js 为三级结构：系统壳 -> 23 个业务域 -> 页面
const SYS = (genRoutes || [])[0]
const GROUPS = SYS && SYS.children ? SYS.children : (genRoutes || [])
const BASE_PATH = SYS && SYS.path ? SYS.path : ''

// 由路由表反查业务表对应页面路径，避免硬编码分组 code
function pathOf(table) {
  for (const g of GROUPS) {
    for (const c of (g.children || [])) {
      if (c.path && c.path.indexOf(table + '/list') === 0) {
        return BASE_PATH + '/' + g.path + '/' + c.path
      }
    }
  }
  return '/home'
}

export default {
  name: 'Home',
  data() {
    return {
      userName: localStorage.getItem('username') || '管理员',
      kpis: [
        { label: '客户档案', tag: '客商主数据', table: 'erp_customer', icon: 'OfficeBuilding', color: '#1e3a8a', bg: '#e8ecfb', count: null },
        { label: '物料档案', tag: '物料主数据', table: 'erp_material', icon: 'Box', color: '#d97706', bg: '#fef5e7', count: null },
        { label: '采购订单', tag: '采购协同', table: 'erp_po_order', icon: 'Document', color: '#2563eb', bg: '#ebf2ff', count: null },
        { label: '销售订单', tag: '销售协同', table: 'erp_so_order', icon: 'Tickets', color: '#7c3aed', bg: '#f3edff', count: null },
        { label: '即时库存', tag: '库存管理', table: 'erp_inv_stock', icon: 'House', color: '#0d9488', bg: '#e6f8f5', count: null },
        { label: '生产工单', tag: '车间制造', table: 'erp_wo_order', icon: 'DataAnalysis', color: '#d97706', bg: '#fef5e7', count: null },
        { label: '会计凭证', tag: '财务总账', table: 'erp_gl_voucher', icon: 'Wallet', color: '#1e3a8a', bg: '#e8ecfb', count: null },
        { label: '应收发票', tag: '应收管理', table: 'erp_ar_invoice', icon: 'CircleCheck', color: '#dc2626', bg: '#fdecec', count: null }
      ].map(k => ({ ...k, path: pathOf(k.table) })),
      flow: [
        { title: '主数据建档', desc: '组织、物料、客商与科目', table: 'erp_material' },
        { title: '采购协同', desc: '询价、合同、订单与收货', table: 'erp_po_order' },
        { title: '库存流转', desc: '出入库、调拨与盘点', table: 'erp_inv_in' },
        { title: '生产制造', desc: 'MRP、工单、质检与入库', table: 'erp_wo_order' },
        { title: '销售发货', desc: '报价、订单、发运与开票', table: 'erp_so_delivery' },
        { title: '财务结算', desc: '凭证、总账、应收应付', table: 'erp_gl_voucher' }
      ].map(s => ({ ...s, path: pathOf(s.table) }))
    }
  },
  computed: {
    subsystems() {
      return SUBSYSTEMS.map(sub => ({
        ...sub,
        pageCount: sub.menus.reduce((sum, m) => sum + m.pages.length, 0)
      }))
    },
    domains() {
      return GROUPS.map((g, i) => {
        const first = (g.children || []).find(c => typeof c.component === 'function')
        return {
          title: (g.meta && g.meta.title) || g.name,
          subName: '23 个业务域',
          count: (g.children || []).filter(c => typeof c.component === 'function').length,
          icon: ICONS[i % ICONS.length],
          path: first ? BASE_PATH + '/' + g.path + '/' + first.path : '/home'
        }
      })
    }
  },
  created() {
    this.loadKpis()
  },
  methods: {
    enterSubsystem(sub) {
      localStorage.setItem('cc_active_subsystem', sub.id)
      this.go(getDefaultPage(sub))
    },
    async loadKpis() {
      await Promise.all(this.kpis.map(async k => {
        try {
          const res = await request.post('/' + k.table + '/page', { pageNum: 1, pageSize: 1 })
          k.count = toPageData(res).data.total
        } catch (e) {
          k.count = '—'
        }
      }))
    },
    go(path) {
      if (path) this.$router.push(path)
    }
  }
}
</script>

<style scoped>
.home { padding: 2px 0 20px; }
.welcome-banner {
  display: flex; align-items: center; justify-content: space-between; gap: 20px;
  padding: 24px 28px; border-radius: 12px; color: #fff;
  background: linear-gradient(115deg, #0a315d 0%, #1e3a8a 58%, #1285b8 100%);
  box-shadow: 0 6px 20px rgba(15, 91, 168, 0.18); position: relative; overflow: hidden;
}
.welcome-banner::after {
  content: ''; position: absolute; right: -60px; top: -90px; width: 280px; height: 280px;
  border-radius: 50%; background: rgba(109, 240, 222, 0.16); filter: blur(20px);
}
.banner-left { display: flex; align-items: center; gap: 16px; position: relative; z-index: 1; }
.banner-logo { width: 50px; height: 50px; }
.banner-title { font-size: 21px; font-weight: 700; letter-spacing: 1px; }
.banner-sub { font-size: 12.5px; color: rgba(226, 243, 255, .82); margin-top: 5px; }
.banner-right { display: flex; gap: 9px; position: relative; z-index: 1; flex-wrap: wrap; }
.banner-chip {
  display: inline-flex; align-items: center; gap: 5px; padding: 6px 12px; border-radius: 20px;
  background: rgba(255,255,255,.13); border: 1px solid rgba(255,255,255,.2); font-size: 12px; white-space: nowrap;
}
.section-head { display: flex; align-items: center; gap: 10px; margin: 24px 0 14px; }
.section-bar { width: 4px; height: 17px; border-radius: 3px; background: linear-gradient(180deg, #1e3a8a, #d97706); }
.section-head h3 { margin: 0; font-size: 16px; font-weight: 650; color: #17324f; }
.section-hint { font-size: 12px; color: #8b9cb2; margin-left: 4px; }

.subsystem-grid { display: grid; grid-template-columns: repeat(7, minmax(0, 1fr)); gap: 10px; }
.subsystem-card {
  position: relative; padding: 14px 10px 12px; border-radius: 10px; cursor: pointer;
  background: #fff; border: 1px solid #e4e8f2; text-align: center;
  transition: transform .16s ease, box-shadow .16s ease, border-color .16s ease;
}
.subsystem-card::before {
  content: ''; position: absolute; left: 0; right: 0; top: 0; height: 3px;
  border-radius: 10px 10px 0 0; background: var(--sub-accent);
}
.subsystem-card:hover { transform: translateY(-3px); border-color: var(--sub-accent); box-shadow: 0 8px 20px rgba(15, 62, 112, .1); }
.subsystem-icon {
  width: 38px; height: 38px; margin: 0 auto 9px; border-radius: 10px;
  display: flex; align-items: center; justify-content: center; font-size: 19px;
  color: var(--sub-accent); background: color-mix(in srgb, var(--sub-accent) 11%, white);
}
.subsystem-name { font-size: 13px; font-weight: 650; color: #17324f; white-space: nowrap; }
.subsystem-meta { font-size: 11px; color: #7c8fa8; margin-top: 4px; }
.subsystem-en { font-size: 9px; letter-spacing: .6px; color: #a9b7c9; margin-top: 5px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

.kpi-grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 14px; }
.kpi-card {
  background: #fff; border: 1px solid #e4e8f2; border-radius: 10px; padding: 16px 18px;
  cursor: pointer; transition: transform .16s ease, box-shadow .16s ease, border-color .16s ease;
}
.kpi-card:hover { transform: translateY(-2px); border-color: #b9d5f0; box-shadow: 0 8px 22px rgba(15, 62, 112, .09); }
.kpi-top { display: flex; align-items: center; justify-content: space-between; }
.kpi-icon { width: 36px; height: 36px; border-radius: 9px; display: flex; align-items: center; justify-content: center; font-size: 18px; }
.kpi-tag { font-size: 11px; color: #8395ac; background: #f4f6fb; padding: 3px 9px; border-radius: 10px; }
.kpi-value { font-size: 28px; font-weight: 700; color: #17324f; margin: 10px 0 2px; font-variant-numeric: tabular-nums; }
.kpi-label { font-size: 13px; font-weight: 600; color: #43556d; }
.kpi-link { font-size: 11.5px; color: #1e3a8a; margin-top: 8px; display: flex; align-items: center; gap: 3px; }

.flow-card {
  display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: 10px;
  background: #fff; border: 1px solid #e4e8f2; border-radius: 10px; padding: 18px;
}
.flow-step { padding: 12px; border-radius: 8px; background: #f7fbff; border: 1px solid #e8f1fa; cursor: pointer; transition: all .16s; }
.flow-step:hover { background: #eaf4fd; border-color: #b7d6f2; }
.flow-num { font-size: 11px; font-weight: 700; color: #d97706; letter-spacing: 1px; }
.flow-title { font-size: 14px; font-weight: 650; color: #17324f; margin: 6px 0 4px; }
.flow-desc { font-size: 11.5px; color: #8294aa; line-height: 1.5; }

.domain-grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px; }
.domain-card {
  display: flex; align-items: center; gap: 11px; padding: 14px 15px;
  background: #fff; border: 1px solid #e4e8f2; border-radius: 10px; cursor: pointer;
  transition: all .16s ease;
}
.domain-card:hover { border-color: #9ec6ea; box-shadow: 0 6px 16px rgba(15, 62, 112, .08); }
.domain-icon {
  width: 36px; height: 36px; flex: 0 0 36px; border-radius: 9px;
  background: linear-gradient(135deg, #eaf4fd, #e6f9f6); color: #1e3a8a;
  display: flex; align-items: center; justify-content: center; font-size: 17px;
}
.domain-info { flex: 1; min-width: 0; }
.domain-title { font-size: 13.5px; font-weight: 600; color: #1f3550; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.domain-count { font-size: 11.5px; color: #8b9cb2; margin-top: 2px; }
.domain-arrow { font-size: 12px; color: #a8bacd; }

@media (max-width: 1280px) {
  .subsystem-grid { grid-template-columns: repeat(4, minmax(0, 1fr)); }
  .kpi-grid, .domain-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .flow-card { grid-template-columns: repeat(3, minmax(0, 1fr)); }
}
@media (max-width: 760px) {
  .subsystem-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
}
</style>
