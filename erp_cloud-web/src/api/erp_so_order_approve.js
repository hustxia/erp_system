import request, { toPageData } from '@/utils/request'

// 订单审批接口：erp_so_order_approve（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoOrderApproveList(params) {
  return request({
    url: '/api/demo/erp_so_order_approve/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoOrderApprove(params) {
  return request({
    url: '/api/demo/erp_so_order_approve/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoOrderApproveDetail(id) {
  return request({
    url: `/api/demo/erp_so_order_approve/${id}`,
    method: 'get'
  })
}
export function createErpSoOrderApprove(data) {
  return request({
    url: '/api/demo/erp_so_order_approve',
    method: 'post',
    data
  })
}
export function updateErpSoOrderApprove(id, data) {
  return request({
    url: '/api/demo/erp_so_order_approve',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoOrderApprove(id) {
  return request({
    url: `/api/demo/erp_so_order_approve/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
