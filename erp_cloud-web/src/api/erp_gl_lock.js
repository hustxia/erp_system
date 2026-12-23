import request, { toPageData } from '@/utils/request'

// 账期锁定接口：erp_gl_lock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlLockList(params) {
  return request({
    url: '/api/demo/erp_gl_lock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlLock(params) {
  return request({
    url: '/api/demo/erp_gl_lock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlLockDetail(id) {
  return request({
    url: `/api/demo/erp_gl_lock/${id}`,
    method: 'get'
  })
}
export function createErpGlLock(data) {
  return request({
    url: '/api/demo/erp_gl_lock',
    method: 'post',
    data
  })
}
export function updateErpGlLock(id, data) {
  return request({
    url: '/api/demo/erp_gl_lock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlLock(id) {
  return request({
    url: `/api/demo/erp_gl_lock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
