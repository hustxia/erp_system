import request, { toPageData } from '@/utils/request'

// 现金流分析接口：erp_bi_cashflow_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiCashflowAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_cashflow_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiCashflowAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_cashflow_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiCashflowAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_cashflow_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiCashflowAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_cashflow_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiCashflowAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_cashflow_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiCashflowAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_cashflow_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiCashflowAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_cashflow_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
