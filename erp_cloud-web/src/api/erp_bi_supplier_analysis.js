import request, { toPageData } from '@/utils/request'

// 供应商分析接口：erp_bi_supplier_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiSupplierAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_supplier_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiSupplierAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_supplier_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiSupplierAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_supplier_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiSupplierAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_supplier_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiSupplierAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_supplier_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiSupplierAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_supplier_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiSupplierAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_supplier_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
