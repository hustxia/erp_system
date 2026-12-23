import request, { toPageData } from '@/utils/request'

// 成本预算接口：erp_cost_budget（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostBudgetList(params) {
  return request({
    url: '/api/demo/erp_cost_budget/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostBudget(params) {
  return request({
    url: '/api/demo/erp_cost_budget/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostBudgetDetail(id) {
  return request({
    url: `/api/demo/erp_cost_budget/${id}`,
    method: 'get'
  })
}
export function createErpCostBudget(data) {
  return request({
    url: '/api/demo/erp_cost_budget',
    method: 'post',
    data
  })
}
export function updateErpCostBudget(id, data) {
  return request({
    url: '/api/demo/erp_cost_budget',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostBudget(id) {
  return request({
    url: `/api/demo/erp_cost_budget/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
