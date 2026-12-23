import request, { toPageData } from '@/utils/request'

// 订单审批接口：erp_po_order_approve（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoOrderApproveList(params) {
  return request({
    url: '/api/demo/erp_po_order_approve/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoOrderApprove(params) {
  return request({
    url: '/api/demo/erp_po_order_approve/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoOrderApproveDetail(id) {
  return request({
    url: `/api/demo/erp_po_order_approve/${id}`,
    method: 'get'
  })
}
export function createErpPoOrderApprove(data) {
  return request({
    url: '/api/demo/erp_po_order_approve',
    method: 'post',
    data
  })
}
export function updateErpPoOrderApprove(id, data) {
  return request({
    url: '/api/demo/erp_po_order_approve',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoOrderApprove(id) {
  return request({
    url: `/api/demo/erp_po_order_approve/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
