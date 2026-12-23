import request, { toPageData } from '@/utils/request'

// 反结账接口：erp_gl_reopen（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlReopenList(params) {
  return request({
    url: '/api/demo/erp_gl_reopen/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlReopen(params) {
  return request({
    url: '/api/demo/erp_gl_reopen/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlReopenDetail(id) {
  return request({
    url: `/api/demo/erp_gl_reopen/${id}`,
    method: 'get'
  })
}
export function createErpGlReopen(data) {
  return request({
    url: '/api/demo/erp_gl_reopen',
    method: 'post',
    data
  })
}
export function updateErpGlReopen(id, data) {
  return request({
    url: '/api/demo/erp_gl_reopen',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlReopen(id) {
  return request({
    url: `/api/demo/erp_gl_reopen/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
