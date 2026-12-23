import request, { toPageData } from '@/utils/request'

// 预算控制接口：erp_gl_budget_control（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlBudgetControlList(params) {
  return request({
    url: '/api/demo/erp_gl_budget_control/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlBudgetControl(params) {
  return request({
    url: '/api/demo/erp_gl_budget_control/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlBudgetControlDetail(id) {
  return request({
    url: `/api/demo/erp_gl_budget_control/${id}`,
    method: 'get'
  })
}
export function createErpGlBudgetControl(data) {
  return request({
    url: '/api/demo/erp_gl_budget_control',
    method: 'post',
    data
  })
}
export function updateErpGlBudgetControl(id, data) {
  return request({
    url: '/api/demo/erp_gl_budget_control',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlBudgetControl(id) {
  return request({
    url: `/api/demo/erp_gl_budget_control/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
