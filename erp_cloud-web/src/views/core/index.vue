<template>
  <div class="core-page">
    <div class="core-banner">
      <div class="banner-left">
        <div class="banner-tag"><el-icon><DataAnalysis /></el-icon> 生产级数据模型 · 审查报告第 10 章落地</div>
        <h2>核心业务闭环模型</h2>
        <p>依据《ERP表结构业务合规性审查报告》与 V1_2 人力资源重新设计重建规范表：统一雪花 ID、审计字段、DECIMAL 精度、唯一约束、物理外键、CHECK 规则与不可变库存事务。</p>
      </div>
      <div class="banner-right">
        <el-button size="small" type="primary" plain @click="$router.push('/core/hr')">人力资源模型 · 低重复率</el-button>
        <span class="banner-chip"><el-icon><Files /></el-icon> {{ overview.tableCount || 76 }} 张规范表</span>
        <span class="banner-chip"><el-icon><CircleCheck /></el-icon> {{ reconcile.passed || 0 }}/{{ reconcile.total || 0 }} 项对账通过</span>
      </div>
    </div>

    <div class="stat-grid">
      <div class="stat-card" v-for="s in stats" :key="s.label">
        <div class="stat-icon" :style="{ background: s.bg, color: s.color }"><el-icon><component :is="s.icon" /></el-icon></div>
        <div class="stat-body">
          <div class="stat-value">{{ s.value }}</div>
          <div class="stat-label">{{ s.label }}</div>
        </div>
      </div>
    </div>

    <div class="panel">
      <div class="panel-head">
        <div class="panel-title"><el-icon><CircleCheckFilled /></el-icon> 数据库级对账校验</div>
        <el-button size="small" :loading="loading" @click="loadAll">重新校验</el-button>
      </div>
      <div class="check-grid">
        <div class="check-item" v-for="c in reconcile.checks || []" :key="c.name" :class="c.passed ? 'ok' : 'fail'">
          <div class="check-top">
            <el-icon><component :is="c.passed ? 'CircleCheckFilled' : 'CircleCloseFilled'" /></el-icon>
            <span class="check-name">{{ c.name }}</span>
            <span class="check-badge">{{ c.passed ? 'PASS' : 'FAIL' }}</span>
          </div>
          <div class="check-detail">{{ c.detail }}</div>
        </div>
      </div>
    </div>

    <div class="panel">
      <div class="panel-head">
        <div class="panel-title"><el-icon><Connection /></el-icon> 七域业务闭环数据</div>
        <span class="panel-sub">点击切换业务域，查看真实主外键关联与中文名称联动</span>
      </div>
      <el-tabs v-model="activeDomain" @tab-click="handleTabClick">
        <el-tab-pane v-for="d in domains" :key="d.key" :label="d.name" :name="d.key">
          <template #label>
            <span class="tab-label"><el-icon><component :is="d.icon" /></el-icon> {{ d.name }}</span>
          </template>
        </el-tab-pane>
      </el-tabs>
      <div v-if="domainData.title" class="domain-desc">
        <strong>{{ domainData.title }}</strong> · {{ domainData.description }}
      </div>
      <div v-loading="domainLoading" class="blocks">
        <div class="block" v-for="(b, idx) in domainData.blocks || []" :key="idx">
          <div class="block-head">
            <span>{{ b.title }}</span>
            <el-tag size="small" type="info">{{ b.rowCount }} 行</el-tag>
          </div>
          <el-table :data="b.rows" size="small" border stripe empty-text="暂无数据" max-height="360">
            <el-table-column v-for="col in b.columns" :key="col" :prop="col" :label="labelOf(col)" min-width="110" show-overflow-tooltip>
              <template #default="{ row }">
                <span :class="cellClass(col, row[col])">{{ formatCell(col, row[col]) }}</span>
              </template>
            </el-table-column>
          </el-table>
        </div>
        <el-empty v-if="!domainLoading && (!domainData.blocks || !domainData.blocks.length)" description="暂无业务数据" />
      </div>
    </div>

    <div class="panel">
      <div class="panel-head">
        <div class="panel-title"><el-icon><Document /></el-icon> 规范核心表结构清单（{{ CORE_TABLES.length }} + HR {{ HR_TABLES.length }}）</div>
        <el-input v-model="tableKeyword" placeholder="搜索表名或中文说明" clearable size="small" style="width: 240px">
          <template #prefix><el-icon><Search /></el-icon></template>
        </el-input>
      </div>
      <div class="table-cards">
        <div class="table-card" v-for="t in filteredTables" :key="t.name">
          <div class="tc-name">{{ t.name }}</div>
          <div class="tc-title">{{ t.title }}</div>
          <div class="tc-meta">{{ t.section }} · {{ t.fields }} 字段 · {{ rowOf(t.name) }} 行</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import request from '@/utils/request'
import { DOMAINS, CORE_TABLES, HR_TABLES, labelOf } from '@/config/core-model'

const loading = ref(false)
const domainLoading = ref(false)
const overview = ref({})
const reconcile = ref({})
const domainData = ref({})
const activeDomain = ref('p2p')
const tableKeyword = ref('')

const domains = DOMAINS
const stats = computed(() => [
  { label: '规范核心表', value: overview.value.tableCount || (CORE_TABLES.length + HR_TABLES.length), icon: 'Files', bg: '#e8f3ff', color: '#1d6fe0' },
  { label: '演示数据行', value: overview.value.rowCount || 0, icon: 'DataLine', bg: '#e7f8f3', color: '#0f9e7a' },
  { label: '物理外键', value: overview.value.foreignKeyCount || 0, icon: 'Link', bg: '#fff3e6', color: '#e07a1d' },
  { label: 'CHECK 约束', value: overview.value.checkCount || 0, icon: 'Lock', bg: '#f0ecff', color: '#6d4de0' },
  { label: '对账通过', value: (reconcile.value.passed || 0) + '/' + (reconcile.value.total || 0), icon: 'CircleCheck', bg: '#e7f8f3', color: '#0f9e7a' }
])
const filteredTables = computed(() => {
  const kw = tableKeyword.value.trim().toLowerCase()
  if (!kw) return CORE_TABLES
  return CORE_TABLES.filter(t => t.name.includes(kw) || t.title.toLowerCase().includes(kw))
})
const tableRows = computed(() => {
  const map = {}
  for (const t of overview.value.tables || []) map[t.tableName] = t.rowCount
  return map
})
function rowOf(name) { return tableRows.value[name] ?? '—' }

function formatCell(col, val) {
  if (val === null || val === undefined || val === '') return '—'
  if (col === 'transaction_type') return val === 1 ? '入库' : (val === 2 ? '出库' : String(val))
  if (col === 'doc_status' || col === 'post_status' || col === 'approval_status') {
    const map = { 0: '未过账/草稿', 1: '已提交/已过账', 2: '已审批/已冲销', 3: '执行中', 4: '已完成', 5: '已关闭', 9: '已作废' }
    return map[val] || String(val)
  }
  if (col === 'partner_type') return val === 1 ? '供应商' : (val === 2 ? '客户' : String(val))
  if (typeof val === 'number' && (col.includes('amount') || col.includes('pay') || col.includes('salary') || col.includes('gross') || col.includes('deduction'))) {
    return '¥' + Number(val).toLocaleString('zh-CN', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
  }
  if (typeof val === 'string' && val.length > 42) return val.slice(0, 42) + '...'
  return String(val)
}
function cellClass(col, val) {
  if (col === 'post_status' && val === 1) return 'tag-ok'
  if (col === 'transaction_type' && val === 1) return 'tag-in'
  if (col === 'transaction_type' && val === 2) return 'tag-out'
  return ''
}

async function loadAll() {
  loading.value = true
  try {
    const [ov, rc] = await Promise.all([
      request.get('/core/overview'),
      request.get('/core/reconcile')
    ])
    overview.value = ov.data || {}
    reconcile.value = rc.data || {}
  } finally {
    loading.value = false
  }
}
function handleTabClick(pane) {
  const key = pane && pane.props && pane.props.name
  if (key) loadDomain(key)
}
async function loadDomain(key) {
  const domain = key || activeDomain.value
  domainLoading.value = true
  try {
    const res = await request.get('/core/domain/' + domain)
    domainData.value = res.data || {}
  } finally {
    domainLoading.value = false
  }
}
onMounted(() => { loadAll(); loadDomain(activeDomain.value) })
</script>

<style scoped>
.core-page { display: flex; flex-direction: column; gap: 16px; }
.core-banner {
  display: flex; align-items: center; justify-content: space-between; gap: 20px;
  padding: 22px 26px; border-radius: 14px; color: #fff;
  background: linear-gradient(115deg, #0d2b5c 0%, #16488f 55%, #0d7a91 100%);
  box-shadow: 0 8px 24px rgba(15, 61, 128, .18);
}
.banner-tag { display: inline-flex; align-items: center; gap: 6px; font-size: 11px; letter-spacing: .5px; padding: 4px 10px; border-radius: 12px; background: rgba(255,255,255,.16); }
.core-banner h2 { margin: 10px 0 6px; font-size: 22px; font-weight: 700; }
.core-banner p { margin: 0; font-size: 12.5px; line-height: 1.7; color: #cfe2f8; max-width: 760px; }
.banner-right { display: flex; flex-direction: column; gap: 8px; flex-shrink: 0; }
.banner-chip { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; padding: 6px 12px; border-radius: 8px; background: rgba(255,255,255,.14); }
.stat-grid { display: grid; grid-template-columns: repeat(5, minmax(0, 1fr)); gap: 12px; }
.stat-card { display: flex; align-items: center; gap: 12px; padding: 16px; background: #fff; border-radius: 12px; border: 1px solid #e8eef7; }
.stat-icon { width: 42px; height: 42px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 20px; }
.stat-value { font-size: 21px; font-weight: 700; color: #14294a; line-height: 1.2; }
.stat-label { font-size: 12px; color: #7c8fa8; margin-top: 3px; }
.panel { background: #fff; border-radius: 12px; border: 1px solid #e8eef7; padding: 18px 20px 22px; }
.panel-head { display: flex; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 14px; }
.panel-title { display: flex; align-items: center; gap: 7px; font-size: 15px; font-weight: 700; color: #14294a; }
.panel-sub { font-size: 12px; color: #8b9cb2; }
.check-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 10px; }
.check-item { padding: 12px 14px; border-radius: 10px; border: 1px solid #d9f2e6; background: #f4fbf7; }
.check-item.fail { border-color: #f8d2d2; background: #fff6f6; }
.check-top { display: flex; align-items: center; gap: 7px; font-size: 13px; font-weight: 600; color: #0f7a57; }
.check-item.fail .check-top { color: #c93b3b; }
.check-name { flex: 1; }
.check-badge { font-size: 10px; font-weight: 700; letter-spacing: .5px; padding: 2px 7px; border-radius: 8px; background: #d9f5e6; }
.check-item.fail .check-badge { background: #fde0e0; }
.check-detail { font-size: 11.5px; color: #6f859b; margin-top: 6px; }
.tab-label { display: inline-flex; align-items: center; gap: 5px; }
.domain-desc { font-size: 12.5px; color: #5d748f; background: #f5f8fe; border-left: 3px solid #2a73d9; padding: 9px 12px; border-radius: 0 6px 6px 0; margin-bottom: 14px; }
.blocks { display: flex; flex-direction: column; gap: 16px; }
.block-head { display: flex; align-items: center; justify-content: space-between; font-size: 13px; font-weight: 600; color: #1d3456; margin-bottom: 8px; }
.tag-ok { color: #0f9e7a; font-weight: 600; }
.tag-in { color: #0f9e7a; font-weight: 600; }
.tag-out { color: #d9534f; font-weight: 600; }
.table-cards { display: grid; grid-template-columns: repeat(auto-fill, minmax(210px, 1fr)); gap: 10px; }
.table-card { border: 1px solid #e6edf7; border-radius: 9px; padding: 10px 12px; background: #fafcff; }
.tc-name { font-size: 13px; font-weight: 700; color: #1a4b8f; font-family: ui-monospace, SFMono-Regular, Menlo, monospace; }
.tc-title { font-size: 12.5px; color: #2c3f5a; margin-top: 3px; }
.tc-meta { font-size: 11px; color: #8b9cb2; margin-top: 4px; }
@media (max-width: 1200px) { .stat-grid { grid-template-columns: repeat(3, minmax(0, 1fr)); } }
@media (max-width: 760px) { .stat-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } .core-banner { flex-direction: column; align-items: flex-start; } }
</style>
