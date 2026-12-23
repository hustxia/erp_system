import request, { toPageData } from '@/utils/request'

// 会话令牌接口：erp_sys_session（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysSessionList(params) {
  return request({
    url: '/api/demo/erp_sys_session/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysSessionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_session/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysSession(params) {
  return request({
    url: '/api/demo/erp_sys_session/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysSessionDetail(id) {
  return request({
    url: `/api/demo/erp_sys_session/${id}`,
    method: 'get'
  })
}
export function createErpSysSession(data) {
  return request({
    url: '/api/demo/erp_sys_session',
    method: 'post',
    data
  })
}
export function updateErpSysSession(id, data) {
  return request({
    url: '/api/demo/erp_sys_session',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysSession(id) {
  return request({
    url: `/api/demo/erp_sys_session/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
