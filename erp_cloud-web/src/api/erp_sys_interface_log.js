import request, { toPageData } from '@/utils/request'

// 接口日志接口：erp_sys_interface_log（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysInterfaceLogList(params) {
  return request({
    url: '/api/demo/erp_sys_interface_log/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysInterfaceLogOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_interface_log/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysInterfaceLog(params) {
  return request({
    url: '/api/demo/erp_sys_interface_log/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysInterfaceLogDetail(id) {
  return request({
    url: `/api/demo/erp_sys_interface_log/${id}`,
    method: 'get'
  })
}
export function createErpSysInterfaceLog(data) {
  return request({
    url: '/api/demo/erp_sys_interface_log',
    method: 'post',
    data
  })
}
export function updateErpSysInterfaceLog(id, data) {
  return request({
    url: '/api/demo/erp_sys_interface_log',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysInterfaceLog(id) {
  return request({
    url: `/api/demo/erp_sys_interface_log/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
