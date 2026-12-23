import request, { toPageData } from '@/utils/request'

// 预算明细接口：erp_gl_budget_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlBudgetItemList(params) {
  return request({
    url: '/api/demo/erp_gl_budget_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlBudgetItem(params) {
  return request({
    url: '/api/demo/erp_gl_budget_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlBudgetItemDetail(id) {
  return request({
    url: `/api/demo/erp_gl_budget_item/${id}`,
    method: 'get'
  })
}
export function createErpGlBudgetItem(data) {
  return request({
    url: '/api/demo/erp_gl_budget_item',
    method: 'post',
    data
  })
}
export function updateErpGlBudgetItem(id, data) {
  return request({
    url: '/api/demo/erp_gl_budget_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlBudgetItem(id) {
  return request({
    url: `/api/demo/erp_gl_budget_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
