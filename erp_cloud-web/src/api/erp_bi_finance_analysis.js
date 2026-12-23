import request, { toPageData } from '@/utils/request'

// 财务分析接口：erp_bi_finance_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiFinanceAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_finance_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiFinanceAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_finance_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiFinanceAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_finance_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiFinanceAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_finance_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiFinanceAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_finance_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiFinanceAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_finance_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiFinanceAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_finance_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
