import request, { toPageData } from '@/utils/request'

// 角色权限接口：erp_sys_role_permission（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysRolePermissionList(params) {
  return request({
    url: '/api/demo/erp_sys_role_permission/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysRolePermissionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_role_permission/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysRolePermission(params) {
  return request({
    url: '/api/demo/erp_sys_role_permission/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysRolePermissionDetail(id) {
  return request({
    url: `/api/demo/erp_sys_role_permission/${id}`,
    method: 'get'
  })
}
export function createErpSysRolePermission(data) {
  return request({
    url: '/api/demo/erp_sys_role_permission',
    method: 'post',
    data
  })
}
export function updateErpSysRolePermission(id, data) {
  return request({
    url: '/api/demo/erp_sys_role_permission',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysRolePermission(id) {
  return request({
    url: `/api/demo/erp_sys_role_permission/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
