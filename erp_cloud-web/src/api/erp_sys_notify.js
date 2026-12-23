import request, { toPageData } from '@/utils/request'

// 通知模板接口：erp_sys_notify（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysNotifyList(params) {
  return request({
    url: '/api/demo/erp_sys_notify/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysNotifyOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_notify/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysNotify(params) {
  return request({
    url: '/api/demo/erp_sys_notify/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysNotifyDetail(id) {
  return request({
    url: `/api/demo/erp_sys_notify/${id}`,
    method: 'get'
  })
}
export function createErpSysNotify(data) {
  return request({
    url: '/api/demo/erp_sys_notify',
    method: 'post',
    data
  })
}
export function updateErpSysNotify(id, data) {
  return request({
    url: '/api/demo/erp_sys_notify',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysNotify(id) {
  return request({
    url: `/api/demo/erp_sys_notify/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
