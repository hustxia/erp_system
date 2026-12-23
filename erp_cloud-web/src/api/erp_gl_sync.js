import request, { toPageData } from '@/utils/request'

// 总账同步接口：erp_gl_sync（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlSyncList(params) {
  return request({
    url: '/api/demo/erp_gl_sync/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlSync(params) {
  return request({
    url: '/api/demo/erp_gl_sync/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlSyncDetail(id) {
  return request({
    url: `/api/demo/erp_gl_sync/${id}`,
    method: 'get'
  })
}
export function createErpGlSync(data) {
  return request({
    url: '/api/demo/erp_gl_sync',
    method: 'post',
    data
  })
}
export function updateErpGlSync(id, data) {
  return request({
    url: '/api/demo/erp_gl_sync',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlSync(id) {
  return request({
    url: `/api/demo/erp_gl_sync/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
