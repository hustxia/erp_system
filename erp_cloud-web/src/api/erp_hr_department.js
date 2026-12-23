import request, { toPageData } from '@/utils/request'

// 部门档案接口：erp_hr_department（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrDepartmentList(params) {
  return request({
    url: '/api/demo/erp_hr_department/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrDepartment(params) {
  return request({
    url: '/api/demo/erp_hr_department/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrDepartmentDetail(id) {
  return request({
    url: `/api/demo/erp_hr_department/${id}`,
    method: 'get'
  })
}
export function createErpHrDepartment(data) {
  return request({
    url: '/api/demo/erp_hr_department',
    method: 'post',
    data
  })
}
export function updateErpHrDepartment(id, data) {
  return request({
    url: '/api/demo/erp_hr_department',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrDepartment(id) {
  return request({
    url: `/api/demo/erp_hr_department/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
