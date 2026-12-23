import request, { toPageData } from '@/utils/request'

// 发料明细接口：erp_inv_delivery_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvDeliveryItemList(params) {
  return request({
    url: '/api/demo/erp_inv_delivery_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvDeliveryItem(params) {
  return request({
    url: '/api/demo/erp_inv_delivery_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvDeliveryItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_delivery_item/${id}`,
    method: 'get'
  })
}
export function createErpInvDeliveryItem(data) {
  return request({
    url: '/api/demo/erp_inv_delivery_item',
    method: 'post',
    data
  })
}
export function updateErpInvDeliveryItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_delivery_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvDeliveryItem(id) {
  return request({
    url: `/api/demo/erp_inv_delivery_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
