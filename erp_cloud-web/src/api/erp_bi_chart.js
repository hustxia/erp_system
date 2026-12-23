import request, { toPageData } from '@/utils/request'

// 图表配置接口：erp_bi_chart（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiChartList(params) {
  return request({
    url: '/api/demo/erp_bi_chart/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiChartOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_chart/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiChart(params) {
  return request({
    url: '/api/demo/erp_bi_chart/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiChartDetail(id) {
  return request({
    url: `/api/demo/erp_bi_chart/${id}`,
    method: 'get'
  })
}
export function createErpBiChart(data) {
  return request({
    url: '/api/demo/erp_bi_chart',
    method: 'post',
    data
  })
}
export function updateErpBiChart(id, data) {
  return request({
    url: '/api/demo/erp_bi_chart',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiChart(id) {
  return request({
    url: `/api/demo/erp_bi_chart/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
