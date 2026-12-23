import request, { toPageData } from '@/utils/request'

// 假期类型接口：erp_hr_leave_type（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrLeaveTypeList(params) {
  return request({
    url: '/api/demo/erp_hr_leave_type/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrLeaveType(params) {
  return request({
    url: '/api/demo/erp_hr_leave_type/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrLeaveTypeDetail(id) {
  return request({
    url: `/api/demo/erp_hr_leave_type/${id}`,
    method: 'get'
  })
}
export function createErpHrLeaveType(data) {
  return request({
    url: '/api/demo/erp_hr_leave_type',
    method: 'post',
    data
  })
}
export function updateErpHrLeaveType(id, data) {
  return request({
    url: '/api/demo/erp_hr_leave_type',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrLeaveType(id) {
  return request({
    url: `/api/demo/erp_hr_leave_type/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
