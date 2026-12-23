import request, { toPageData } from '@/utils/request'

// 趋势分析接口：erp_bi_trend（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiTrendList(params) {
  return request({
    url: '/api/demo/erp_bi_trend/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiTrendOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_trend/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiTrend(params) {
  return request({
    url: '/api/demo/erp_bi_trend/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiTrendDetail(id) {
  return request({
    url: `/api/demo/erp_bi_trend/${id}`,
    method: 'get'
  })
}
export function createErpBiTrend(data) {
  return request({
    url: '/api/demo/erp_bi_trend',
    method: 'post',
    data
  })
}
export function updateErpBiTrend(id, data) {
  return request({
    url: '/api/demo/erp_bi_trend',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiTrend(id) {
  return request({
    url: `/api/demo/erp_bi_trend/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
