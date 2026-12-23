import request, { toPageData } from '@/utils/request'

// 安全策略接口：erp_sys_security（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysSecurityList(params) {
  return request({
    url: '/api/demo/erp_sys_security/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysSecurityOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_security/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysSecurity(params) {
  return request({
    url: '/api/demo/erp_sys_security/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysSecurityDetail(id) {
  return request({
    url: `/api/demo/erp_sys_security/${id}`,
    method: 'get'
  })
}
export function createErpSysSecurity(data) {
  return request({
    url: '/api/demo/erp_sys_security',
    method: 'post',
    data
  })
}
export function updateErpSysSecurity(id, data) {
  return request({
    url: '/api/demo/erp_sys_security',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysSecurity(id) {
  return request({
    url: `/api/demo/erp_sys_security/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
