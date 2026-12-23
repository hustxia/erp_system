import request, { toPageData } from '@/utils/request'

// 健康检查接口：erp_sys_health（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysHealthList(params) {
  return request({
    url: '/api/demo/erp_sys_health/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysHealthOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_health/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysHealth(params) {
  return request({
    url: '/api/demo/erp_sys_health/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysHealthDetail(id) {
  return request({
    url: `/api/demo/erp_sys_health/${id}`,
    method: 'get'
  })
}
export function createErpSysHealth(data) {
  return request({
    url: '/api/demo/erp_sys_health',
    method: 'post',
    data
  })
}
export function updateErpSysHealth(id, data) {
  return request({
    url: '/api/demo/erp_sys_health',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysHealth(id) {
  return request({
    url: `/api/demo/erp_sys_health/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
