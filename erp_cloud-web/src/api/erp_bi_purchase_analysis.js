import request, { toPageData } from '@/utils/request'

// 采购分析接口：erp_bi_purchase_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiPurchaseAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_purchase_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiPurchaseAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_purchase_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiPurchaseAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_purchase_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiPurchaseAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_purchase_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiPurchaseAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_purchase_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiPurchaseAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_purchase_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiPurchaseAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_purchase_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
