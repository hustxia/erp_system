import request, { toPageData } from '@/utils/request'

// 库位档案接口：erp_location（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpLocationList(params) {
  return request({
    url: '/api/demo/erp_location/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpLocation(params) {
  return request({
    url: '/api/demo/erp_location/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpLocationDetail(id) {
  return request({
    url: `/api/demo/erp_location/${id}`,
    method: 'get'
  })
}
export function createErpLocation(data) {
  return request({
    url: '/api/demo/erp_location',
    method: 'post',
    data
  })
}
export function updateErpLocation(id, data) {
  return request({
    url: '/api/demo/erp_location',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpLocation(id) {
  return request({
    url: `/api/demo/erp_location/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
