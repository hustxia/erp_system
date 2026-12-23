import request, { toPageData } from '@/utils/request'

// IP白名单接口：erp_sys_ip_white（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysIpWhiteList(params) {
  return request({
    url: '/api/demo/erp_sys_ip_white/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysIpWhiteOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_ip_white/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysIpWhite(params) {
  return request({
    url: '/api/demo/erp_sys_ip_white/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysIpWhiteDetail(id) {
  return request({
    url: `/api/demo/erp_sys_ip_white/${id}`,
    method: 'get'
  })
}
export function createErpSysIpWhite(data) {
  return request({
    url: '/api/demo/erp_sys_ip_white',
    method: 'post',
    data
  })
}
export function updateErpSysIpWhite(id, data) {
  return request({
    url: '/api/demo/erp_sys_ip_white',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysIpWhite(id) {
  return request({
    url: `/api/demo/erp_sys_ip_white/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
