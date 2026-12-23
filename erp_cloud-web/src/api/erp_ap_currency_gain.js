import request, { toPageData } from '@/utils/request'

// 汇兑调整接口：erp_ap_currency_gain（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApCurrencyGainList(params) {
  return request({
    url: '/api/demo/erp_ap_currency_gain/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApCurrencyGain(params) {
  return request({
    url: '/api/demo/erp_ap_currency_gain/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApCurrencyGainDetail(id) {
  return request({
    url: `/api/demo/erp_ap_currency_gain/${id}`,
    method: 'get'
  })
}
export function createErpApCurrencyGain(data) {
  return request({
    url: '/api/demo/erp_ap_currency_gain',
    method: 'post',
    data
  })
}
export function updateErpApCurrencyGain(id, data) {
  return request({
    url: '/api/demo/erp_ap_currency_gain',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApCurrencyGain(id) {
  return request({
    url: `/api/demo/erp_ap_currency_gain/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
