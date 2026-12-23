import request, { toPageData } from '@/utils/request'

// 生产分析接口：erp_bi_production_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiProductionAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_production_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiProductionAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_production_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiProductionAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_production_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiProductionAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_production_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiProductionAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_production_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiProductionAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_production_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiProductionAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_production_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
