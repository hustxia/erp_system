import request, { toPageData } from '@/utils/request'

// 员工档案接口：erp_hr_employee（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrEmployeeList(params) {
  return request({
    url: '/api/demo/erp_hr_employee/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrEmployee(params) {
  return request({
    url: '/api/demo/erp_hr_employee/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrEmployeeDetail(id) {
  return request({
    url: `/api/demo/erp_hr_employee/${id}`,
    method: 'get'
  })
}
export function createErpHrEmployee(data) {
  return request({
    url: '/api/demo/erp_hr_employee',
    method: 'post',
    data
  })
}
export function updateErpHrEmployee(id, data) {
  return request({
    url: '/api/demo/erp_hr_employee',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrEmployee(id) {
  return request({
    url: `/api/demo/erp_hr_employee/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
