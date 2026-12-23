import request, { toPageData } from '@/utils/request'

// 预测分析接口：erp_bi_forecast_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiForecastAnalysisList(params) {
  return request({
    url: '/api/demo/erp_bi_forecast_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiForecastAnalysisOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_forecast_analysis/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiForecastAnalysis(params) {
  return request({
    url: '/api/demo/erp_bi_forecast_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiForecastAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_bi_forecast_analysis/${id}`,
    method: 'get'
  })
}
export function createErpBiForecastAnalysis(data) {
  return request({
    url: '/api/demo/erp_bi_forecast_analysis',
    method: 'post',
    data
  })
}
export function updateErpBiForecastAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_bi_forecast_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiForecastAnalysis(id) {
  return request({
    url: `/api/demo/erp_bi_forecast_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
