import request, { toPageData } from '@/utils/request'

// 菜单资源接口：erp_sys_menu（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysMenuList(params) {
  return request({
    url: '/api/demo/erp_sys_menu/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysMenuOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_menu/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysMenu(params) {
  return request({
    url: '/api/demo/erp_sys_menu/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysMenuDetail(id) {
  return request({
    url: `/api/demo/erp_sys_menu/${id}`,
    method: 'get'
  })
}
export function createErpSysMenu(data) {
  return request({
    url: '/api/demo/erp_sys_menu',
    method: 'post',
    data
  })
}
export function updateErpSysMenu(id, data) {
  return request({
    url: '/api/demo/erp_sys_menu',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysMenu(id) {
  return request({
    url: `/api/demo/erp_sys_menu/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
