import request, { toPageData } from '@/utils/request'

// 装箱明细接口：erp_wms_packing_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPackingItemList(params) {
  return request({
    url: '/api/demo/erp_wms_packing_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPackingItem(params) {
  return request({
    url: '/api/demo/erp_wms_packing_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPackingItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_packing_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsPackingItem(data) {
  return request({
    url: '/api/demo/erp_wms_packing_item',
    method: 'post',
    data
  })
}
export function updateErpWmsPackingItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_packing_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPackingItem(id) {
  return request({
    url: `/api/demo/erp_wms_packing_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
