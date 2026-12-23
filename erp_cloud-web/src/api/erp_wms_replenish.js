import request, { toPageData } from '@/utils/request'

// 补货单接口：erp_wms_replenish（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsReplenishList(params) {
  return request({
    url: '/api/demo/erp_wms_replenish/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsReplenish(params) {
  return request({
    url: '/api/demo/erp_wms_replenish/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsReplenishDetail(id) {
  return request({
    url: `/api/demo/erp_wms_replenish/${id}`,
    method: 'get'
  })
}
export function createErpWmsReplenish(data) {
  return request({
    url: '/api/demo/erp_wms_replenish',
    method: 'post',
    data
  })
}
export function updateErpWmsReplenish(id, data) {
  return request({
    url: '/api/demo/erp_wms_replenish',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsReplenish(id) {
  return request({
    url: `/api/demo/erp_wms_replenish/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
