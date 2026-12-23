import request, { toPageData } from '@/utils/request'

// 系统监控接口：erp_sys_monitor（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysMonitorList(params) {
  return request({
    url: '/api/demo/erp_sys_monitor/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysMonitorOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_monitor/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysMonitor(params) {
  return request({
    url: '/api/demo/erp_sys_monitor/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysMonitorDetail(id) {
  return request({
    url: `/api/demo/erp_sys_monitor/${id}`,
    method: 'get'
  })
}
export function createErpSysMonitor(data) {
  return request({
    url: '/api/demo/erp_sys_monitor',
    method: 'post',
    data
  })
}
export function updateErpSysMonitor(id, data) {
  return request({
    url: '/api/demo/erp_sys_monitor',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysMonitor(id) {
  return request({
    url: `/api/demo/erp_sys_monitor/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
