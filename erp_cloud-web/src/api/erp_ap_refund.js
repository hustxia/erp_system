import request, { toPageData } from '@/utils/request'

// 退款收回接口：erp_ap_refund（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApRefundList(params) {
  return request({
    url: '/api/demo/erp_ap_refund/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApRefund(params) {
  return request({
    url: '/api/demo/erp_ap_refund/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApRefundDetail(id) {
  return request({
    url: `/api/demo/erp_ap_refund/${id}`,
    method: 'get'
  })
}
export function createErpApRefund(data) {
  return request({
    url: '/api/demo/erp_ap_refund',
    method: 'post',
    data
  })
}
export function updateErpApRefund(id, data) {
  return request({
    url: '/api/demo/erp_ap_refund',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApRefund(id) {
  return request({
    url: `/api/demo/erp_ap_refund/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
