import request, { toPageData } from '@/utils/request'

// 利润表接口：erp_gl_is（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlIsList(params) {
  return request({
    url: '/api/demo/erp_gl_is/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlIs(params) {
  return request({
    url: '/api/demo/erp_gl_is/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlIsDetail(id) {
  return request({
    url: `/api/demo/erp_gl_is/${id}`,
    method: 'get'
  })
}
export function createErpGlIs(data) {
  return request({
    url: '/api/demo/erp_gl_is',
    method: 'post',
    data
  })
}
export function updateErpGlIs(id, data) {
  return request({
    url: '/api/demo/erp_gl_is',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlIs(id) {
  return request({
    url: `/api/demo/erp_gl_is/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
