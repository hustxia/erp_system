import request, { toPageData } from '@/utils/request'

// 版本记录接口：erp_sys_version（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysVersionList(params) {
  return request({
    url: '/api/demo/erp_sys_version/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysVersionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_version/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysVersion(params) {
  return request({
    url: '/api/demo/erp_sys_version/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysVersionDetail(id) {
  return request({
    url: `/api/demo/erp_sys_version/${id}`,
    method: 'get'
  })
}
export function createErpSysVersion(data) {
  return request({
    url: '/api/demo/erp_sys_version',
    method: 'post',
    data
  })
}
export function updateErpSysVersion(id, data) {
  return request({
    url: '/api/demo/erp_sys_version',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysVersion(id) {
  return request({
    url: `/api/demo/erp_sys_version/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
