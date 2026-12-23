import request, { toPageData } from '@/utils/request'

// 移库明细接口：erp_wms_move_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsMoveItemList(params) {
  return request({
    url: '/api/demo/erp_wms_move_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsMoveItem(params) {
  return request({
    url: '/api/demo/erp_wms_move_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsMoveItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_move_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsMoveItem(data) {
  return request({
    url: '/api/demo/erp_wms_move_item',
    method: 'post',
    data
  })
}
export function updateErpWmsMoveItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_move_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsMoveItem(id) {
  return request({
    url: `/api/demo/erp_wms_move_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
