import request, { toPageData } from '@/utils/request'

// 指标定义接口：erp_bi_metric（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiMetricList(params) {
  return request({
    url: '/api/demo/erp_bi_metric/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiMetricOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_metric/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiMetric(params) {
  return request({
    url: '/api/demo/erp_bi_metric/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiMetricDetail(id) {
  return request({
    url: `/api/demo/erp_bi_metric/${id}`,
    method: 'get'
  })
}
export function createErpBiMetric(data) {
  return request({
    url: '/api/demo/erp_bi_metric',
    method: 'post',
    data
  })
}
export function updateErpBiMetric(id, data) {
  return request({
    url: '/api/demo/erp_bi_metric',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiMetric(id) {
  return request({
    url: `/api/demo/erp_bi_metric/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
