import request, { toPageData } from '@/utils/request'

// 角色菜单接口：erp_sys_role_menu（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysRoleMenuList(params) {
  return request({
    url: '/api/demo/erp_sys_role_menu/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysRoleMenuOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_role_menu/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysRoleMenu(params) {
  return request({
    url: '/api/demo/erp_sys_role_menu/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysRoleMenuDetail(id) {
  return request({
    url: `/api/demo/erp_sys_role_menu/${id}`,
    method: 'get'
  })
}
export function createErpSysRoleMenu(data) {
  return request({
    url: '/api/demo/erp_sys_role_menu',
    method: 'post',
    data
  })
}
export function updateErpSysRoleMenu(id, data) {
  return request({
    url: '/api/demo/erp_sys_role_menu',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysRoleMenu(id) {
  return request({
    url: `/api/demo/erp_sys_role_menu/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
