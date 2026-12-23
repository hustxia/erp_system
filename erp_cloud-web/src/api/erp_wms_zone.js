import request, { toPageData } from '@/utils/request'

// 库区接口：erp_wms_zone（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsZoneList(params) {
  return request({
    url: '/api/demo/erp_wms_zone/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsZone(params) {
  return request({
    url: '/api/demo/erp_wms_zone/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsZoneDetail(id) {
  return request({
    url: `/api/demo/erp_wms_zone/${id}`,
    method: 'get'
  })
}
export function createErpWmsZone(data) {
  return request({
    url: '/api/demo/erp_wms_zone',
    method: 'post',
    data
  })
}
export function updateErpWmsZone(id, data) {
  return request({
    url: '/api/demo/erp_wms_zone',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsZone(id) {
  return request({
    url: `/api/demo/erp_wms_zone/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
