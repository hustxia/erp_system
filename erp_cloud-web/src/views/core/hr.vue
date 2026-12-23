<template>
  <div class="hr-page">
    <div class="hr-banner">
      <div class="banner-left">
        <div class="banner-tag"><el-icon><User /></el-icon> V1_2 人力资源模型重新设计 · 低字段重复率</div>
        <h2>人力资源规范化模型</h2>
        <p>自然人 / 雇佣关系解耦，复用 org、gl_account、gl_period、gl_voucher、currency 核心主数据；以字典、薪资项目与事件流水取代原 50 张 erp_hr_* 同构模板表，新增薪资项、假期类型、异动类型零 DDL。</p>
      </div>
      <div class="banner-right">
        <span class="banner-chip"><el-icon><Files /></el-icon> {{ hrOverview.hrTableCount || 22 }} 张 HR 规范表</span>
        <span class="banner-chip"><el-icon><CircleCheck /></el-icon> {{ hrReconcile.passed || 0 }}/{{ hrReconcile.total || 0 }} 项 HR 对账通过</span>
      </div>
    </div>

    <div class="compare-grid">
      <div class="compare-card before">
        <div class="compare-head"><span class="dot red"></span> 原演示模型 <code>erp_hr_* · 50 张表</code></div>
        <div class="compare-num">{{ fmtPct(hrOverview.legacyTemplateDuplicationRatio ?? 80) }}<small> 最大同构模板列占比</small></div>
        <div class="compare-meta">{{ hrOverview.legacyHrColumnCount || 1200 }} 列仅 4 种字段模板；40 张表完全共用同一套 24 列（18 业务 + 6 通用）</div>
      </div>
      <div class="compare-arrow"><el-icon><Right /></el-icon></div>
      <div class="compare-card after">
        <div class="compare-head"><span class="dot green"></span> V1_2 重新设计 <code>hr_* · 22 张表</code></div>
        <div class="compare-num">{{ fmtPct(hrOverview.hrBusinessDuplicationRatio ?? 13.86) }}<small> 业务字段重复率（仅必要外键）</small></div>
        <div class="compare-meta">{{ hrOverview.hrBusinessColumnCount || 166 }} 个业务字段中仅 {{ hrOverview.hrBusinessDuplicateColumnCount || 23 }} 个为跨表关联外键；其余 7×22 列为必要审计字段</div>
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
        <div class="panel-title"><el-icon><CircleCheckFilled /></el-icon> HR 专项对账校验</div>
        <el-button size="small" :loading="loading" @click="loadAll">重新校验</el-button>
      </div>
      <div class="check-grid">
        <div class="check-item" v-for="c in hrReconcile.checks || []" :key="c.name" :class="c.passed ? 'ok' : 'fail'">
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
        <div class="panel-title"><el-icon><Connection /></el-icon> HR 全业务闭环数据</div>
        <span class="panel-sub">字段名中文联动 · 项目化薪资 · 总账凭证与成本分摊贯通</span>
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
      </div>
    </div>

    <div class="panel">
      <div class="panel-head">
        <div class="panel-title"><el-icon><Document /></el-icon> 22 张 HR 规范表清单</div>
        <div class="reuse-chips">
          <span class="reuse-label">复用核心主数据</span>
          <el-tag v-for="t in reuseTables" :key="t" size="small" type="success" effect="plain">{{ t }}</el-tag>
        </div>
      </div>
      <div class="table-cards">
        <div class="table-card" v-for="t in hrTables" :key="t.name">
          <div class="tc-name">{{ t.name }}</div>
          <div class="tc-title">{{ t.title }}</div>
          <div class="tc-meta">{{ t.group }} · {{ t.fields }} 字段 · {{ t.fks }} 外键 · {{ t.checks }} CHECK</div>
          <div class="tc-note">{{ t.note }}</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import request from '@/utils/request'
import { HR_TABLES, HR_METRICS, labelOf } from '@/config/core-model'

const loading = ref(false)
const domainLoading = ref(false)
const hrOverview = ref({})
const hrReconcile = ref({})
const domainData = ref({})

const hrTables = HR_TABLES
const reuseTables = HR_METRICS.reused_core_tables || []
const stats = computed(() => [
  { label: 'HR 规范表', value: hrOverview.value.hrTableCount || 22, icon: 'Files', bg: '#e8f3ff', color: '#1d6fe0' },
  { label: '字段总数', value: hrOverview.value.hrColumnCount || 320, icon: 'Grid', bg: '#e7f8f3', color: '#0f9e7a' },
  { label: '物理外键', value: hrOverview.value.hrTableCount ? (hrOverview.value.tables || []).reduce((a, t) => a + (t.foreignKeyCount || 0), 0) : 41, icon: 'Link', bg: '#fff3e6', color: '#e07a1d' },
  { label: 'CHECK 约束', value: hrOverview.value.hrTableCount ? (hrOverview.value.tables || []).reduce((a, t) => a + (t.checkCount || 0), 0) : 49, icon: 'Lock', bg: '#f0ecff', color: '#6d4de0' },
  { label: '对账通过', value: (hrReconcile.value.passed || 0) + '/' + (hrReconcile.value.total || 0), icon: 'CircleCheck', bg: '#e7f8f3', color: '#0f9e7a' }
])

function fmtPct(v) { return Number(v || 0).toFixed(2) + '%' }
function formatCell(col, val) {
  if (val === null || val === undefined || val === '') return '—'
  const statusMap = {
    employment_status: { 1: '试用', 2: '在职', 3: '停薪留职', 4: '离职' },
    approve_status: { 0: '草稿', 1: '待审', 2: '通过', 3: '驳回' },
    contract_status: { 1: '履行中', 2: '已续签', 3: '已解除', 4: '已到期' },
    item_category: { 1: '应发', 2: '代扣代缴', 3: '其他扣款', 4: '企业承担' },
    calc_status: { 0: '未计算', 1: '计算中', 2: '已计算', 3: '失败' },
    pay_status: { 0: '未发放', 1: '部分发放', 2: '已发放' },
    payment_status: { 0: '未发放', 1: '已发放', 2: '发放失败' }
  }
  if (statusMap[col]) return statusMap[col][val] || String(val)
  if (typeof val === 'number' && (col.includes('amount') || col.includes('gross') || col.includes('deduction') || col.includes('net') || col.includes('pay') || col.includes('tax') || col === 'base_amount')) {
    return '¥' + Number(val).toLocaleString('zh-CN', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
  }
  if (typeof val === 'string' && val.length > 42) return val.slice(0, 42) + '...'
  return String(val)
}
function cellClass(col, val) {
  if (col === 'payment_status' && val === 1) return 'tag-ok'
  if (col === 'pay_status' && val === 2) return 'tag-ok'
  return ''
}

async function loadAll() {
  loading.value = true
  domainLoading.value = true
  try {
    const [ov, rc, dm] = await Promise.all([
      request.get('/core/hr/overview'),
      request.get('/core/hr/reconcile'),
      request.get('/core/hr/domain')
    ])
    hrOverview.value = ov.data || {}
    hrReconcile.value = rc.data || {}
    domainData.value = dm.data || {}
  } finally {
    loading.value = false
    domainLoading.value = false
  }
}
onMounted(loadAll)
</script>

<style scoped>
.hr-page { display: flex; flex-direction: column; gap: 16px; }
.hr-banner {
  display: flex; align-items: center; justify-content: space-between; gap: 20px;
  padding: 22px 26px; border-radius: 14px; color: #fff;
  background: linear-gradient(115deg, #0d2b5c 0%, #16488f 55%, #0d7a91 100%);
  box-shadow: 0 8px 24px rgba(15, 61, 128, .18);
}
.banner-tag { display: inline-flex; align-items: center; gap: 6px; font-size: 11px; letter-spacing: .5px; padding: 4px 10px; border-radius: 12px; background: rgba(255,255,255,.16); }
.hr-banner h2 { margin: 10px 0 6px; font-size: 22px; font-weight: 700; }
.hr-banner p { margin: 0; font-size: 12.5px; line-height: 1.7; color: #cfe2f8; max-width: 780px; }
.banner-right { display: flex; flex-direction: column; gap: 8px; flex-shrink: 0; }
.banner-chip { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; padding: 6px 12px; border-radius: 8px; background: rgba(255,255,255,.14); }
.compare-grid { display: flex; align-items: stretch; gap: 12px; }
.compare-card { flex: 1; background: #fff; border-radius: 12px; border: 1px solid #e8eef7; padding: 16px 20px; }
.compare-card.before { border-left: 4px solid #e05a5a; }
.compare-card.after { border-left: 4px solid #0f9e7a; }
.compare-arrow { display: flex; align-items: center; font-size: 24px; color: #8b9cb2; }
.compare-head { display: flex; align-items: center; gap: 7px; font-size: 13px; font-weight: 700; color: #14294a; }
.compare-head code { font-size: 11px; font-weight: 500; color: #7c8fa8; margin-left: auto; }
.dot { width: 9px; height: 9px; border-radius: 50%; }
.dot.red { background: #e05a5a; }
.dot.green { background: #0f9e7a; }
.compare-num { font-size: 30px; font-weight: 800; color: #14294a; margin: 10px 0 4px; }
.compare-num small { font-size: 12px; font-weight: 500; color: #7c8fa8; }
.compare-meta { font-size: 12px; color: #6f859b; line-height: 1.6; }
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
.blocks { display: flex; flex-direction: column; gap: 16px; }
.block-head { display: flex; align-items: center; justify-content: space-between; font-size: 13px; font-weight: 600; color: #1d3456; margin-bottom: 8px; }
.tag-ok { color: #0f9e7a; font-weight: 600; }
.reuse-chips { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
.reuse-label { font-size: 12px; color: #8b9cb2; margin-right: 2px; }
.table-cards { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 10px; }
.table-card { border: 1px solid #e6edf7; border-radius: 9px; padding: 10px 12px; background: #fafcff; }
.tc-name { font-size: 13px; font-weight: 700; color: #1a4b8f; font-family: ui-monospace, SFMono-Regular, Menlo, monospace; }
.tc-title { font-size: 12.5px; color: #2c3f5a; margin-top: 3px; }
.tc-meta { font-size: 11px; color: #8b9cb2; margin-top: 4px; }
.tc-note { font-size: 11px; color: #6f859b; margin-top: 6px; line-height: 1.5; }
@media (max-width: 1200px) { .stat-grid { grid-template-columns: repeat(3, minmax(0, 1fr)); } }
@media (max-width: 760px) { .stat-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } .compare-grid { flex-direction: column; } .compare-arrow { justify-content: center; transform: rotate(90deg); } .hr-banner { flex-direction: column; align-items: flex-start; } }
</style>
