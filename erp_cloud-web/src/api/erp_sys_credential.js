import request, { toPageData } from '@/utils/request'

// 口令历史接口：erp_sys_credential（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysCredentialList(params) {
  return request({
    url: '/api/demo/erp_sys_credential/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysCredentialOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_credential/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysCredential(params) {
  return request({
    url: '/api/demo/erp_sys_credential/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysCredentialDetail(id) {
  return request({
    url: `/api/demo/erp_sys_credential/${id}`,
    method: 'get'
  })
}
export function createErpSysCredential(data) {
  return request({
    url: '/api/demo/erp_sys_credential',
    method: 'post',
    data
  })
}
export function updateErpSysCredential(id, data) {
  return request({
    url: '/api/demo/erp_sys_credential',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysCredential(id) {
  return request({
    url: `/api/demo/erp_sys_credential/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
