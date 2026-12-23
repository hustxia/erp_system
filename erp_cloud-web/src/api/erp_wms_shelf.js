import request, { toPageData } from '@/utils/request'

// 货架接口：erp_wms_shelf（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsShelfList(params) {
  return request({
    url: '/api/demo/erp_wms_shelf/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsShelf(params) {
  return request({
    url: '/api/demo/erp_wms_shelf/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsShelfDetail(id) {
  return request({
    url: `/api/demo/erp_wms_shelf/${id}`,
    method: 'get'
  })
}
export function createErpWmsShelf(data) {
  return request({
    url: '/api/demo/erp_wms_shelf',
    method: 'post',
    data
  })
}
export function updateErpWmsShelf(id, data) {
  return request({
    url: '/api/demo/erp_wms_shelf',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsShelf(id) {
  return request({
    url: `/api/demo/erp_wms_shelf/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
