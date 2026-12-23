import request, { toPageData } from '@/utils/request'

// 错误日志接口：erp_sys_error（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysErrorList(params) {
  return request({
    url: '/api/demo/erp_sys_error/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysErrorOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_error/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysError(params) {
  return request({
    url: '/api/demo/erp_sys_error/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysErrorDetail(id) {
  return request({
    url: `/api/demo/erp_sys_error/${id}`,
    method: 'get'
  })
}
export function createErpSysError(data) {
  return request({
    url: '/api/demo/erp_sys_error',
    method: 'post',
    data
  })
}
export function updateErpSysError(id, data) {
  return request({
    url: '/api/demo/erp_sys_error',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysError(id) {
  return request({
    url: `/api/demo/erp_sys_error/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
