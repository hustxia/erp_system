import request, { toPageData } from '@/utils/request'

// 发运明细接口：erp_so_shipment_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoShipmentItemList(params) {
  return request({
    url: '/api/demo/erp_so_shipment_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoShipmentItem(params) {
  return request({
    url: '/api/demo/erp_so_shipment_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoShipmentItemDetail(id) {
  return request({
    url: `/api/demo/erp_so_shipment_item/${id}`,
    method: 'get'
  })
}
export function createErpSoShipmentItem(data) {
  return request({
    url: '/api/demo/erp_so_shipment_item',
    method: 'post',
    data
  })
}
export function updateErpSoShipmentItem(id, data) {
  return request({
    url: '/api/demo/erp_so_shipment_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoShipmentItem(id) {
  return request({
    url: `/api/demo/erp_so_shipment_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
