import request, { toPageData } from '@/utils/request'

// 销售分析接口：erp_bi_sales_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiSalesAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_sales_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiSalesAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_sales_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiSalesAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_sales_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiSalesAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_sales_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiSalesAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_sales_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiSalesAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_sales_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiSalesAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_sales_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
