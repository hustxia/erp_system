import request, { toPageData } from '@/utils/request'

// 指标值接口：erp_bi_metric_value（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiMetricValueList(params) {
  return request({
    url: '/api/demo/erp_bi_metric_value/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiMetricValueOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_metric_value/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiMetricValue(params) {
  return request({
    url: '/api/demo/erp_bi_metric_value/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiMetricValueDetail(id) {
  return request({
    url: `/api/demo/erp_bi_metric_value/${id}`,
    method: 'get'
  })
}
export function createErpBiMetricValue(data) {
  return request({
    url: '/api/demo/erp_bi_metric_value',
    method: 'post',
    data
  })
}
export function updateErpBiMetricValue(id, data) {
  return request({
    url: '/api/demo/erp_bi_metric_value',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiMetricValue(id) {
  return request({
    url: `/api/demo/erp_bi_metric_value/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
