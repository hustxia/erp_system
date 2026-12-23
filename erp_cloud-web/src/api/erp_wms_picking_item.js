import request, { toPageData } from '@/utils/request'

// 拣货明细接口：erp_wms_picking_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPickingItemList(params) {
  return request({
    url: '/api/demo/erp_wms_picking_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPickingItem(params) {
  return request({
    url: '/api/demo/erp_wms_picking_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPickingItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_picking_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsPickingItem(data) {
  return request({
    url: '/api/demo/erp_wms_picking_item',
    method: 'post',
    data
  })
}
export function updateErpWmsPickingItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_picking_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPickingItem(id) {
  return request({
    url: `/api/demo/erp_wms_picking_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
