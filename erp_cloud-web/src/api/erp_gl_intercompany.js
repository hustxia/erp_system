import request, { toPageData } from '@/utils/request'

// 内部往来接口：erp_gl_intercompany（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlIntercompanyList(params) {
  return request({
    url: '/api/demo/erp_gl_intercompany/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlIntercompany(params) {
  return request({
    url: '/api/demo/erp_gl_intercompany/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlIntercompanyDetail(id) {
  return request({
    url: `/api/demo/erp_gl_intercompany/${id}`,
    method: 'get'
  })
}
export function createErpGlIntercompany(data) {
  return request({
    url: '/api/demo/erp_gl_intercompany',
    method: 'post',
    data
  })
}
export function updateErpGlIntercompany(id, data) {
  return request({
    url: '/api/demo/erp_gl_intercompany',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlIntercompany(id) {
  return request({
    url: `/api/demo/erp_gl_intercompany/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
