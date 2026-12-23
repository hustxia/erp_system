import request, { toPageData } from '@/utils/request'

// 短信配置接口：erp_sys_sms（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysSmsList(params) {
  return request({
    url: '/api/demo/erp_sys_sms/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysSmsOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_sms/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysSms(params) {
  return request({
    url: '/api/demo/erp_sys_sms/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysSmsDetail(id) {
  return request({
    url: `/api/demo/erp_sys_sms/${id}`,
    method: 'get'
  })
}
export function createErpSysSms(data) {
  return request({
    url: '/api/demo/erp_sys_sms',
    method: 'post',
    data
  })
}
export function updateErpSysSms(id, data) {
  return request({
    url: '/api/demo/erp_sys_sms',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysSms(id) {
  return request({
    url: `/api/demo/erp_sys_sms/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
