import request, { toPageData } from '@/utils/request'

// 利润分析接口：erp_bi_profit_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiProfitAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_profit_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiProfitAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_profit_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiProfitAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_profit_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiProfitAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_profit_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiProfitAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_profit_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiProfitAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_profit_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiProfitAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_profit_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
