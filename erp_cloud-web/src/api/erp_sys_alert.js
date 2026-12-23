import request, { toPageData } from '@/utils/request'

// 系统告警接口：erp_sys_alert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysAlertList(params) {
  return request({
    url: '/api/demo/erp_sys_alert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysAlertOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_alert/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysAlert(params) {
  return request({
    url: '/api/demo/erp_sys_alert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysAlertDetail(id) {
  return request({
    url: `/api/demo/erp_sys_alert/${id}`,
    method: 'get'
  })
}
export function createErpSysAlert(data) {
  return request({
    url: '/api/demo/erp_sys_alert',
    method: 'post',
    data
  })
}
export function updateErpSysAlert(id, data) {
  return request({
    url: '/api/demo/erp_sys_alert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysAlert(id) {
  return request({
    url: `/api/demo/erp_sys_alert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
