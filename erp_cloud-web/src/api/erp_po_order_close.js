import request, { toPageData } from '@/utils/request'

// 订单关闭接口：erp_po_order_close（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoOrderCloseList(params) {
  return request({
    url: '/api/demo/erp_po_order_close/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoOrderClose(params) {
  return request({
    url: '/api/demo/erp_po_order_close/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoOrderCloseDetail(id) {
  return request({
    url: `/api/demo/erp_po_order_close/${id}`,
    method: 'get'
  })
}
export function createErpPoOrderClose(data) {
  return request({
    url: '/api/demo/erp_po_order_close',
    method: 'post',
    data
  })
}
export function updateErpPoOrderClose(id, data) {
  return request({
    url: '/api/demo/erp_po_order_close',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoOrderClose(id) {
  return request({
    url: `/api/demo/erp_po_order_close/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
