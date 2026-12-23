import request, { toPageData } from '@/utils/request'

// 库位接口：erp_wms_location（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsLocationList(params) {
  return request({
    url: '/api/demo/erp_wms_location/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsLocation(params) {
  return request({
    url: '/api/demo/erp_wms_location/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsLocationDetail(id) {
  return request({
    url: `/api/demo/erp_wms_location/${id}`,
    method: 'get'
  })
}
export function createErpWmsLocation(data) {
  return request({
    url: '/api/demo/erp_wms_location',
    method: 'post',
    data
  })
}
export function updateErpWmsLocation(id, data) {
  return request({
    url: '/api/demo/erp_wms_location',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsLocation(id) {
  return request({
    url: `/api/demo/erp_wms_location/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
