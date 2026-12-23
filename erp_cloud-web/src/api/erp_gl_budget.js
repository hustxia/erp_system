import request, { toPageData } from '@/utils/request'

// 财务预算接口：erp_gl_budget（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlBudgetList(params) {
  return request({
    url: '/api/demo/erp_gl_budget/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlBudget(params) {
  return request({
    url: '/api/demo/erp_gl_budget/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlBudgetDetail(id) {
  return request({
    url: `/api/demo/erp_gl_budget/${id}`,
    method: 'get'
  })
}
export function createErpGlBudget(data) {
  return request({
    url: '/api/demo/erp_gl_budget',
    method: 'post',
    data
  })
}
export function updateErpGlBudget(id, data) {
  return request({
    url: '/api/demo/erp_gl_budget',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlBudget(id) {
  return request({
    url: `/api/demo/erp_gl_budget/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
