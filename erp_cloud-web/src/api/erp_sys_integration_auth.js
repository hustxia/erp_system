import request, { toPageData } from '@/utils/request'

// 接口授权记录接口：erp_sys_integration_auth（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysIntegrationAuthList(params) {
  return request({
    url: '/api/demo/erp_sys_integration_auth/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysIntegrationAuthOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_integration_auth/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysIntegrationAuth(params) {
  return request({
    url: '/api/demo/erp_sys_integration_auth/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysIntegrationAuthDetail(id) {
  return request({
    url: `/api/demo/erp_sys_integration_auth/${id}`,
    method: 'get'
  })
}
export function createErpSysIntegrationAuth(data) {
  return request({
    url: '/api/demo/erp_sys_integration_auth',
    method: 'post',
    data
  })
}
export function updateErpSysIntegrationAuth(id, data) {
  return request({
    url: '/api/demo/erp_sys_integration_auth',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysIntegrationAuth(id) {
  return request({
    url: `/api/demo/erp_sys_integration_auth/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
