import request, { toPageData } from '@/utils/request'

// 订单取消接口：erp_po_order_cancel（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoOrderCancelList(params) {
  return request({
    url: '/api/demo/erp_po_order_cancel/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoOrderCancel(params) {
  return request({
    url: '/api/demo/erp_po_order_cancel/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoOrderCancelDetail(id) {
  return request({
    url: `/api/demo/erp_po_order_cancel/${id}`,
    method: 'get'
  })
}
export function createErpPoOrderCancel(data) {
  return request({
    url: '/api/demo/erp_po_order_cancel',
    method: 'post',
    data
  })
}
export function updateErpPoOrderCancel(id, data) {
  return request({
    url: '/api/demo/erp_po_order_cancel',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoOrderCancel(id) {
  return request({
    url: `/api/demo/erp_po_order_cancel/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
