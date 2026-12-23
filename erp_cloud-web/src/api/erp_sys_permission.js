import request, { toPageData } from '@/utils/request'

// 权限项接口：erp_sys_permission（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysPermissionList(params) {
  return request({
    url: '/api/demo/erp_sys_permission/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysPermissionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_permission/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysPermission(params) {
  return request({
    url: '/api/demo/erp_sys_permission/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysPermissionDetail(id) {
  return request({
    url: `/api/demo/erp_sys_permission/${id}`,
    method: 'get'
  })
}
export function createErpSysPermission(data) {
  return request({
    url: '/api/demo/erp_sys_permission',
    method: 'post',
    data
  })
}
export function updateErpSysPermission(id, data) {
  return request({
    url: '/api/demo/erp_sys_permission',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysPermission(id) {
  return request({
    url: `/api/demo/erp_sys_permission/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
