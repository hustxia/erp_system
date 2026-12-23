import request, { toPageData } from '@/utils/request'

// 用户角色接口：erp_sys_user_role（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysUserRoleList(params) {
  return request({
    url: '/api/demo/erp_sys_user_role/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysUserRoleOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_user_role/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysUserRole(params) {
  return request({
    url: '/api/demo/erp_sys_user_role/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysUserRoleDetail(id) {
  return request({
    url: `/api/demo/erp_sys_user_role/${id}`,
    method: 'get'
  })
}
export function createErpSysUserRole(data) {
  return request({
    url: '/api/demo/erp_sys_user_role',
    method: 'post',
    data
  })
}
export function updateErpSysUserRole(id, data) {
  return request({
    url: '/api/demo/erp_sys_user_role',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysUserRole(id) {
  return request({
    url: `/api/demo/erp_sys_user_role/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
