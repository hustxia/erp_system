import request, { toPageData } from '@/utils/request'

// 合并报表接口：erp_gl_consolidation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlConsolidationList(params) {
  return request({
    url: '/api/demo/erp_gl_consolidation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlConsolidation(params) {
  return request({
    url: '/api/demo/erp_gl_consolidation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlConsolidationDetail(id) {
  return request({
    url: `/api/demo/erp_gl_consolidation/${id}`,
    method: 'get'
  })
}
export function createErpGlConsolidation(data) {
  return request({
    url: '/api/demo/erp_gl_consolidation',
    method: 'post',
    data
  })
}
export function updateErpGlConsolidation(id, data) {
  return request({
    url: '/api/demo/erp_gl_consolidation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlConsolidation(id) {
  return request({
    url: `/api/demo/erp_gl_consolidation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
