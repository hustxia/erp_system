import request, { toPageData } from '@/utils/request'

// 仓储库存接口：erp_wms_inventory（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsInventoryList(params) {
  return request({
    url: '/api/demo/erp_wms_inventory/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsInventory(params) {
  return request({
    url: '/api/demo/erp_wms_inventory/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsInventoryDetail(id) {
  return request({
    url: `/api/demo/erp_wms_inventory/${id}`,
    method: 'get'
  })
}
export function createErpWmsInventory(data) {
  return request({
    url: '/api/demo/erp_wms_inventory',
    method: 'post',
    data
  })
}
export function updateErpWmsInventory(id, data) {
  return request({
    url: '/api/demo/erp_wms_inventory',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsInventory(id) {
  return request({
    url: `/api/demo/erp_wms_inventory/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
