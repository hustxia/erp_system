import request, { toPageData } from '@/utils/request'

// 出差申请接口：erp_oa_trip（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaTripList(params) {
  return request({
    url: '/api/demo/erp_oa_trip/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaTrip(params) {
  return request({
    url: '/api/demo/erp_oa_trip/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaTripDetail(id) {
  return request({
    url: `/api/demo/erp_oa_trip/${id}`,
    method: 'get'
  })
}
export function createErpOaTrip(data) {
  return request({
    url: '/api/demo/erp_oa_trip',
    method: 'post',
    data
  })
}
export function updateErpOaTrip(id, data) {
  return request({
    url: '/api/demo/erp_oa_trip',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaTrip(id) {
  return request({
    url: `/api/demo/erp_oa_trip/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
