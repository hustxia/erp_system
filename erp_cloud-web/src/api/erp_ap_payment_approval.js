import request, { toPageData } from '@/utils/request'

// 付款审批接口：erp_ap_payment_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPaymentApprovalList(params) {
  return request({
    url: '/api/demo/erp_ap_payment_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPaymentApproval(params) {
  return request({
    url: '/api/demo/erp_ap_payment_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPaymentApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_ap_payment_approval/${id}`,
    method: 'get'
  })
}
export function createErpApPaymentApproval(data) {
  return request({
    url: '/api/demo/erp_ap_payment_approval',
    method: 'post',
    data
  })
}
export function updateErpApPaymentApproval(id, data) {
  return request({
    url: '/api/demo/erp_ap_payment_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPaymentApproval(id) {
  return request({
    url: `/api/demo/erp_ap_payment_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
