import request, { toPageData } from '@/utils/request'

// 接口配置接口：erp_sys_interface（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysInterfaceList(params) {
  return request({
    url: '/api/demo/erp_sys_interface/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysInterfaceOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_interface/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysInterface(params) {
  return request({
    url: '/api/demo/erp_sys_interface/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysInterfaceDetail(id) {
  return request({
    url: `/api/demo/erp_sys_interface/${id}`,
    method: 'get'
  })
}
export function createErpSysInterface(data) {
  return request({
    url: '/api/demo/erp_sys_interface',
    method: 'post',
    data
  })
}
export function updateErpSysInterface(id, data) {
  return request({
    url: '/api/demo/erp_sys_interface',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysInterface(id) {
  return request({
    url: `/api/demo/erp_sys_interface/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
