import request, { toPageData } from '@/utils/request'

// 库位库存接口：erp_inv_location_stock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvLocationStockList(params) {
  return request({
    url: '/api/demo/erp_inv_location_stock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvLocationStock(params) {
  return request({
    url: '/api/demo/erp_inv_location_stock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvLocationStockDetail(id) {
  return request({
    url: `/api/demo/erp_inv_location_stock/${id}`,
    method: 'get'
  })
}
export function createErpInvLocationStock(data) {
  return request({
    url: '/api/demo/erp_inv_location_stock',
    method: 'post',
    data
  })
}
export function updateErpInvLocationStock(id, data) {
  return request({
    url: '/api/demo/erp_inv_location_stock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvLocationStock(id) {
  return request({
    url: `/api/demo/erp_inv_location_stock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
