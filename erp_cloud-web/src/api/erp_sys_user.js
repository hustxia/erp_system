import request, { toPageData } from '@/utils/request'

// 用户档案接口：erp_sys_user（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysUserList(params) {
  return request({
    url: '/api/demo/erp_sys_user/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysUserOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_user/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysUser(params) {
  return request({
    url: '/api/demo/erp_sys_user/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysUserDetail(id) {
  return request({
    url: `/api/demo/erp_sys_user/${id}`,
    method: 'get'
  })
}
export function createErpSysUser(data) {
  return request({
    url: '/api/demo/erp_sys_user',
    method: 'post',
    data
  })
}
export function updateErpSysUser(id, data) {
  return request({
    url: '/api/demo/erp_sys_user',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysUser(id) {
  return request({
    url: `/api/demo/erp_sys_user/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
