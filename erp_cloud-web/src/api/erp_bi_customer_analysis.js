import request, { toPageData } from '@/utils/request'

// 客户分析接口：erp_bi_customer_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiCustomerAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_customer_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiCustomerAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_customer_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiCustomerAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_customer_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiCustomerAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_customer_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiCustomerAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_customer_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiCustomerAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_customer_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiCustomerAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_customer_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
