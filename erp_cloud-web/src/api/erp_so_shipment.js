import request, { toPageData } from '@/utils/request'

// 发运单接口：erp_so_shipment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoShipmentList(params) {
  return request({
    url: '/api/demo/erp_so_shipment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoShipment(params) {
  return request({
    url: '/api/demo/erp_so_shipment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoShipmentDetail(id) {
  return request({
    url: `/api/demo/erp_so_shipment/${id}`,
    method: 'get'
  })
}
export function createErpSoShipment(data) {
  return request({
    url: '/api/demo/erp_so_shipment',
    method: 'post',
    data
  })
}
export function updateErpSoShipment(id, data) {
  return request({
    url: '/api/demo/erp_so_shipment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoShipment(id) {
  return request({
    url: `/api/demo/erp_so_shipment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
