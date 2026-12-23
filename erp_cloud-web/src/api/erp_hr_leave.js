import request, { toPageData } from '@/utils/request'

// 请假单接口：erp_hr_leave（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrLeaveList(params) {
  return request({
    url: '/api/demo/erp_hr_leave/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrLeave(params) {
  return request({
    url: '/api/demo/erp_hr_leave/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrLeaveDetail(id) {
  return request({
    url: `/api/demo/erp_hr_leave/${id}`,
    method: 'get'
  })
}
export function createErpHrLeave(data) {
  return request({
    url: '/api/demo/erp_hr_leave',
    method: 'post',
    data
  })
}
export function updateErpHrLeave(id, data) {
  return request({
    url: '/api/demo/erp_hr_leave',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrLeave(id) {
  return request({
    url: `/api/demo/erp_hr_leave/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
