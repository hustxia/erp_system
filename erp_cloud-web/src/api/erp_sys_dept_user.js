import request, { toPageData } from '@/utils/request'

// 部门用户接口：erp_sys_dept_user（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysDeptUserList(params) {
  return request({
    url: '/api/demo/erp_sys_dept_user/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysDeptUserOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_dept_user/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysDeptUser(params) {
  return request({
    url: '/api/demo/erp_sys_dept_user/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysDeptUserDetail(id) {
  return request({
    url: `/api/demo/erp_sys_dept_user/${id}`,
    method: 'get'
  })
}
export function createErpSysDeptUser(data) {
  return request({
    url: '/api/demo/erp_sys_dept_user',
    method: 'post',
    data
  })
}
export function updateErpSysDeptUser(id, data) {
  return request({
    url: '/api/demo/erp_sys_dept_user',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysDeptUser(id) {
  return request({
    url: `/api/demo/erp_sys_dept_user/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
