import request, { toPageData } from '@/utils/request'

// 出货明细接口：erp_qm_shipping_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmShippingItemList(params) {
  return request({
    url: '/api/demo/erp_qm_shipping_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmShippingItem(params) {
  return request({
    url: '/api/demo/erp_qm_shipping_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmShippingItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_shipping_item/${id}`,
    method: 'get'
  })
}
export function createErpQmShippingItem(data) {
  return request({
    url: '/api/demo/erp_qm_shipping_item',
    method: 'post',
    data
  })
}
export function updateErpQmShippingItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_shipping_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmShippingItem(id) {
  return request({
    url: `/api/demo/erp_qm_shipping_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
