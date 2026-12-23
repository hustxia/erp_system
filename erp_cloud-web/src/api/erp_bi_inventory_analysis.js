import request, { toPageData } from '@/utils/request'

// 库存分析接口：erp_bi_inventory_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiInventoryAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_inventory_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiInventoryAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_inventory_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiInventoryAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_inventory_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiInventoryAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_inventory_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiInventoryAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_inventory_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiInventoryAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_inventory_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiInventoryAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_inventory_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
