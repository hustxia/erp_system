import request, { toPageData } from '@/utils/request'

// 出差单接口：erp_hr_trip（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrTripList(params) {
  return request({
    url: '/api/demo/erp_hr_trip/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrTrip(params) {
  return request({
    url: '/api/demo/erp_hr_trip/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrTripDetail(id) {
  return request({
    url: `/api/demo/erp_hr_trip/${id}`,
    method: 'get'
  })
}
export function createErpHrTrip(data) {
  return request({
    url: '/api/demo/erp_hr_trip',
    method: 'post',
    data
  })
}
export function updateErpHrTrip(id, data) {
  return request({
    url: '/api/demo/erp_hr_trip',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrTrip(id) {
  return request({
    url: `/api/demo/erp_hr_trip/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
