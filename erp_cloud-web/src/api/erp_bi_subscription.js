import request, { toPageData } from '@/utils/request'

// 报表订阅接口：erp_bi_subscription（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiSubscriptionList(params) {
  return request({
    url: '/api/demo/erp_bi_subscription/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiSubscriptionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_subscription/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiSubscription(params) {
  return request({
    url: '/api/demo/erp_bi_subscription/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiSubscriptionDetail(id) {
  return request({
    url: `/api/demo/erp_bi_subscription/${id}`,
    method: 'get'
  })
}
export function createErpBiSubscription(data) {
  return request({
    url: '/api/demo/erp_bi_subscription',
    method: 'post',
    data
  })
}
export function updateErpBiSubscription(id, data) {
  return request({
    url: '/api/demo/erp_bi_subscription',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiSubscription(id) {
  return request({
    url: `/api/demo/erp_bi_subscription/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
