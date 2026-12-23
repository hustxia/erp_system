import request, { toPageData } from '@/utils/request'

// 付款明细接口：erp_ap_payment_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPaymentItemList(params) {
  return request({
    url: '/api/demo/erp_ap_payment_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPaymentItem(params) {
  return request({
    url: '/api/demo/erp_ap_payment_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPaymentItemDetail(id) {
  return request({
    url: `/api/demo/erp_ap_payment_item/${id}`,
    method: 'get'
  })
}
export function createErpApPaymentItem(data) {
  return request({
    url: '/api/demo/erp_ap_payment_item',
    method: 'post',
    data
  })
}
export function updateErpApPaymentItem(id, data) {
  return request({
    url: '/api/demo/erp_ap_payment_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPaymentItem(id) {
  return request({
    url: `/api/demo/erp_ap_payment_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
