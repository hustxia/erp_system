import request, { toPageData } from '@/utils/request'

// 成本分析接口：erp_bi_cost_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiCostAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_cost_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiCostAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_cost_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiCostAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_cost_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiCostAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_cost_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiCostAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_cost_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiCostAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_cost_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiCostAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_cost_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
