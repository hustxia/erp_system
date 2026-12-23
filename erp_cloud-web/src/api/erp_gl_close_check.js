import request, { toPageData } from '@/utils/request'

// 结账检查接口：erp_gl_close_check（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCloseCheckList(params) {
  return request({
    url: '/api/demo/erp_gl_close_check/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCloseCheck(params) {
  return request({
    url: '/api/demo/erp_gl_close_check/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCloseCheckDetail(id) {
  return request({
    url: `/api/demo/erp_gl_close_check/${id}`,
    method: 'get'
  })
}
export function createErpGlCloseCheck(data) {
  return request({
    url: '/api/demo/erp_gl_close_check',
    method: 'post',
    data
  })
}
export function updateErpGlCloseCheck(id, data) {
  return request({
    url: '/api/demo/erp_gl_close_check',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCloseCheck(id) {
  return request({
    url: `/api/demo/erp_gl_close_check/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
