import request, { toPageData } from '@/utils/request'

// 付款单接口：erp_ap_payment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPaymentList(params) {
  return request({
    url: '/api/demo/erp_ap_payment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPayment(params) {
  return request({
    url: '/api/demo/erp_ap_payment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPaymentDetail(id) {
  return request({
    url: `/api/demo/erp_ap_payment/${id}`,
    method: 'get'
  })
}
export function createErpApPayment(data) {
  return request({
    url: '/api/demo/erp_ap_payment',
    method: 'post',
    data
  })
}
export function updateErpApPayment(id, data) {
  return request({
    url: '/api/demo/erp_ap_payment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPayment(id) {
  return request({
    url: `/api/demo/erp_ap_payment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
