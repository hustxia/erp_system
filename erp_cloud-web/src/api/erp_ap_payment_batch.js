import request, { toPageData } from '@/utils/request'

// 付款批次接口：erp_ap_payment_batch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPaymentBatchList(params) {
  return request({
    url: '/api/demo/erp_ap_payment_batch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPaymentBatch(params) {
  return request({
    url: '/api/demo/erp_ap_payment_batch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPaymentBatchDetail(id) {
  return request({
    url: `/api/demo/erp_ap_payment_batch/${id}`,
    method: 'get'
  })
}
export function createErpApPaymentBatch(data) {
  return request({
    url: '/api/demo/erp_ap_payment_batch',
    method: 'post',
    data
  })
}
export function updateErpApPaymentBatch(id, data) {
  return request({
    url: '/api/demo/erp_ap_payment_batch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPaymentBatch(id) {
  return request({
    url: `/api/demo/erp_ap_payment_batch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
