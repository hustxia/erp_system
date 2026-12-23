import request, { toPageData } from '@/utils/request'

// 系统参数接口：erp_sys_param（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysParamList(params) {
  return request({
    url: '/api/demo/erp_sys_param/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysParamOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_param/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysParam(params) {
  return request({
    url: '/api/demo/erp_sys_param/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysParamDetail(id) {
  return request({
    url: `/api/demo/erp_sys_param/${id}`,
    method: 'get'
  })
}
export function createErpSysParam(data) {
  return request({
    url: '/api/demo/erp_sys_param',
    method: 'post',
    data
  })
}
export function updateErpSysParam(id, data) {
  return request({
    url: '/api/demo/erp_sys_param',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysParam(id) {
  return request({
    url: `/api/demo/erp_sys_param/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
