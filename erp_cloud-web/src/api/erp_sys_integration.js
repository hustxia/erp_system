import request, { toPageData } from '@/utils/request'

// 系统集成接口：erp_sys_integration（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysIntegrationList(params) {
  return request({
    url: '/api/demo/erp_sys_integration/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysIntegrationOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_integration/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysIntegration(params) {
  return request({
    url: '/api/demo/erp_sys_integration/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysIntegrationDetail(id) {
  return request({
    url: `/api/demo/erp_sys_integration/${id}`,
    method: 'get'
  })
}
export function createErpSysIntegration(data) {
  return request({
    url: '/api/demo/erp_sys_integration',
    method: 'post',
    data
  })
}
export function updateErpSysIntegration(id, data) {
  return request({
    url: '/api/demo/erp_sys_integration',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysIntegration(id) {
  return request({
    url: `/api/demo/erp_sys_integration/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
