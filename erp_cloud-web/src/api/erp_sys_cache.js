import request, { toPageData } from '@/utils/request'

// 缓存管理接口：erp_sys_cache（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysCacheList(params) {
  return request({
    url: '/api/demo/erp_sys_cache/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysCacheOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_cache/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysCache(params) {
  return request({
    url: '/api/demo/erp_sys_cache/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysCacheDetail(id) {
  return request({
    url: `/api/demo/erp_sys_cache/${id}`,
    method: 'get'
  })
}
export function createErpSysCache(data) {
  return request({
    url: '/api/demo/erp_sys_cache',
    method: 'post',
    data
  })
}
export function updateErpSysCache(id, data) {
  return request({
    url: '/api/demo/erp_sys_cache',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysCache(id) {
  return request({
    url: `/api/demo/erp_sys_cache/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
