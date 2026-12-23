import request, { toPageData } from '@/utils/request'

// 角色档案接口：erp_sys_role（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysRoleList(params) {
  return request({
    url: '/api/demo/erp_sys_role/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysRoleOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_role/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysRole(params) {
  return request({
    url: '/api/demo/erp_sys_role/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysRoleDetail(id) {
  return request({
    url: `/api/demo/erp_sys_role/${id}`,
    method: 'get'
  })
}
export function createErpSysRole(data) {
  return request({
    url: '/api/demo/erp_sys_role',
    method: 'post',
    data
  })
}
export function updateErpSysRole(id, data) {
  return request({
    url: '/api/demo/erp_sys_role',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysRole(id) {
  return request({
    url: `/api/demo/erp_sys_role/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
