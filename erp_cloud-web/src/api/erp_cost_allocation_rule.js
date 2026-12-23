import request, { toPageData } from '@/utils/request'

// 分配规则接口：erp_cost_allocation_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostAllocationRuleList(params) {
  return request({
    url: '/api/demo/erp_cost_allocation_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostAllocationRule(params) {
  return request({
    url: '/api/demo/erp_cost_allocation_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostAllocationRuleDetail(id) {
  return request({
    url: `/api/demo/erp_cost_allocation_rule/${id}`,
    method: 'get'
  })
}
export function createErpCostAllocationRule(data) {
  return request({
    url: '/api/demo/erp_cost_allocation_rule',
    method: 'post',
    data
  })
}
export function updateErpCostAllocationRule(id, data) {
  return request({
    url: '/api/demo/erp_cost_allocation_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostAllocationRule(id) {
  return request({
    url: `/api/demo/erp_cost_allocation_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
