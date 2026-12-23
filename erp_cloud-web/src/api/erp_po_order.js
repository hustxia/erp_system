import request, { toPageData } from '@/utils/request'

// 采购订单接口：erp_po_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoOrderList(params) {
  return request({
    url: '/api/demo/erp_po_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoOrder(params) {
  return request({
    url: '/api/demo/erp_po_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoOrderDetail(id) {
  return request({
    url: `/api/demo/erp_po_order/${id}`,
    method: 'get'
  })
}
export function createErpPoOrder(data) {
  return request({
    url: '/api/demo/erp_po_order',
    method: 'post',
    data
  })
}
export function updateErpPoOrder(id, data) {
  return request({
    url: '/api/demo/erp_po_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoOrder(id) {
  return request({
    url: `/api/demo/erp_po_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
