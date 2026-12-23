import request, { toPageData } from '@/utils/request'

// 退款单接口：erp_ar_refund（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArRefundList(params) {
  return request({
    url: '/api/demo/erp_ar_refund/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArRefund(params) {
  return request({
    url: '/api/demo/erp_ar_refund/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArRefundDetail(id) {
  return request({
    url: `/api/demo/erp_ar_refund/${id}`,
    method: 'get'
  })
}
export function createErpArRefund(data) {
  return request({
    url: '/api/demo/erp_ar_refund',
    method: 'post',
    data
  })
}
export function updateErpArRefund(id, data) {
  return request({
    url: '/api/demo/erp_ar_refund',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArRefund(id) {
  return request({
    url: `/api/demo/erp_ar_refund/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
