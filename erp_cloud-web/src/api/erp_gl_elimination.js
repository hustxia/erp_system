import request, { toPageData } from '@/utils/request'

// 合并抵消接口：erp_gl_elimination（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlEliminationList(params) {
  return request({
    url: '/api/demo/erp_gl_elimination/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlElimination(params) {
  return request({
    url: '/api/demo/erp_gl_elimination/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlEliminationDetail(id) {
  return request({
    url: `/api/demo/erp_gl_elimination/${id}`,
    method: 'get'
  })
}
export function createErpGlElimination(data) {
  return request({
    url: '/api/demo/erp_gl_elimination',
    method: 'post',
    data
  })
}
export function updateErpGlElimination(id, data) {
  return request({
    url: '/api/demo/erp_gl_elimination',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlElimination(id) {
  return request({
    url: `/api/demo/erp_gl_elimination/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
