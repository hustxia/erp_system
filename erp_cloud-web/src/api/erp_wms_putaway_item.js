import request, { toPageData } from '@/utils/request'

// 上架明细接口：erp_wms_putaway_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPutawayItemList(params) {
  return request({
    url: '/api/demo/erp_wms_putaway_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPutawayItem(params) {
  return request({
    url: '/api/demo/erp_wms_putaway_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPutawayItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_putaway_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsPutawayItem(data) {
  return request({
    url: '/api/demo/erp_wms_putaway_item',
    method: 'post',
    data
  })
}
export function updateErpWmsPutawayItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_putaway_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPutawayItem(id) {
  return request({
    url: `/api/demo/erp_wms_putaway_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
