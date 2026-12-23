import request, { toPageData } from '@/utils/request'

// 送货计划接口：erp_po_delivery（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoDeliveryList(params) {
  return request({
    url: '/api/demo/erp_po_delivery/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoDelivery(params) {
  return request({
    url: '/api/demo/erp_po_delivery/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoDeliveryDetail(id) {
  return request({
    url: `/api/demo/erp_po_delivery/${id}`,
    method: 'get'
  })
}
export function createErpPoDelivery(data) {
  return request({
    url: '/api/demo/erp_po_delivery',
    method: 'post',
    data
  })
}
export function updateErpPoDelivery(id, data) {
  return request({
    url: '/api/demo/erp_po_delivery',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoDelivery(id) {
  return request({
    url: `/api/demo/erp_po_delivery/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
