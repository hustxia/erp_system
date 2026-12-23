import request, { toPageData } from '@/utils/request'

// 部门档案接口：erp_department（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpDepartmentList(params) {
  return request({
    url: '/api/demo/erp_department/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpDepartment(params) {
  return request({
    url: '/api/demo/erp_department/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpDepartmentDetail(id) {
  return request({
    url: `/api/demo/erp_department/${id}`,
    method: 'get'
  })
}
export function createErpDepartment(data) {
  return request({
    url: '/api/demo/erp_department',
    method: 'post',
    data
  })
}
export function updateErpDepartment(id, data) {
  return request({
    url: '/api/demo/erp_department',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpDepartment(id) {
  return request({
    url: `/api/demo/erp_department/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
