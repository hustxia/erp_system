import request, { toPageData } from '@/utils/request'

// 在线用户接口：erp_sys_online（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysOnlineList(params) {
  return request({
    url: '/api/demo/erp_sys_online/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysOnlineOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_online/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysOnline(params) {
  return request({
    url: '/api/demo/erp_sys_online/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysOnlineDetail(id) {
  return request({
    url: `/api/demo/erp_sys_online/${id}`,
    method: 'get'
  })
}
export function createErpSysOnline(data) {
  return request({
    url: '/api/demo/erp_sys_online',
    method: 'post',
    data
  })
}
export function updateErpSysOnline(id, data) {
  return request({
    url: '/api/demo/erp_sys_online',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysOnline(id) {
  return request({
    url: `/api/demo/erp_sys_online/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
