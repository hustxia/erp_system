import request, { toPageData } from '@/utils/request'

// 考勤汇总接口：erp_hr_attendance_summary（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrAttendanceSummaryList(params) {
  return request({
    url: '/api/demo/erp_hr_attendance_summary/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrAttendanceSummary(params) {
  return request({
    url: '/api/demo/erp_hr_attendance_summary/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrAttendanceSummaryDetail(id) {
  return request({
    url: `/api/demo/erp_hr_attendance_summary/${id}`,
    method: 'get'
  })
}
export function createErpHrAttendanceSummary(data) {
  return request({
    url: '/api/demo/erp_hr_attendance_summary',
    method: 'post',
    data
  })
}
export function updateErpHrAttendanceSummary(id, data) {
  return request({
    url: '/api/demo/erp_hr_attendance_summary',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrAttendanceSummary(id) {
  return request({
    url: `/api/demo/erp_hr_attendance_summary/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
