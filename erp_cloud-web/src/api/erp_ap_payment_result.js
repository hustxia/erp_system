import request, { toPageData } from '@/utils/request'

// 付款结果接口：erp_ap_payment_result（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPaymentResultList(params) {
  return request({
    url: '/api/demo/erp_ap_payment_result/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPaymentResult(params) {
  return request({
    url: '/api/demo/erp_ap_payment_result/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPaymentResultDetail(id) {
  return request({
    url: `/api/demo/erp_ap_payment_result/${id}`,
    method: 'get'
  })
}
export function createErpApPaymentResult(data) {
  return request({
    url: '/api/demo/erp_ap_payment_result',
    method: 'post',
    data
  })
}
export function updateErpApPaymentResult(id, data) {
  return request({
    url: '/api/demo/erp_ap_payment_result',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPaymentResult(id) {
  return request({
    url: `/api/demo/erp_ap_payment_result/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
