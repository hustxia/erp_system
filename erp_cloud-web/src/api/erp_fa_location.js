import request, { toPageData } from '@/utils/request'

// 资产位置接口：erp_fa_location（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaLocationList(params) {
  return request({
    url: '/api/demo/erp_fa_location/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaLocation(params) {
  return request({
    url: '/api/demo/erp_fa_location/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaLocationDetail(id) {
  return request({
    url: `/api/demo/erp_fa_location/${id}`,
    method: 'get'
  })
}
export function createErpFaLocation(data) {
  return request({
    url: '/api/demo/erp_fa_location',
    method: 'post',
    data
  })
}
export function updateErpFaLocation(id, data) {
  return request({
    url: '/api/demo/erp_fa_location',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaLocation(id) {
  return request({
    url: `/api/demo/erp_fa_location/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
