import request, { toPageData } from '@/utils/request'

// 考勤记录接口：erp_hr_attendance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrAttendanceList(params) {
  return request({
    url: '/api/demo/erp_hr_attendance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrAttendance(params) {
  return request({
    url: '/api/demo/erp_hr_attendance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrAttendanceDetail(id) {
  return request({
    url: `/api/demo/erp_hr_attendance/${id}`,
    method: 'get'
  })
}
export function createErpHrAttendance(data) {
  return request({
    url: '/api/demo/erp_hr_attendance',
    method: 'post',
    data
  })
}
export function updateErpHrAttendance(id, data) {
  return request({
    url: '/api/demo/erp_hr_attendance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrAttendance(id) {
  return request({
    url: `/api/demo/erp_hr_attendance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
