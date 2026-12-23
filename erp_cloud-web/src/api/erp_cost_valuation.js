import request, { toPageData } from '@/utils/request'

// 存货计价接口：erp_cost_valuation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostValuationList(params) {
  return request({
    url: '/api/demo/erp_cost_valuation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostValuation(params) {
  return request({
    url: '/api/demo/erp_cost_valuation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostValuationDetail(id) {
  return request({
    url: `/api/demo/erp_cost_valuation/${id}`,
    method: 'get'
  })
}
export function createErpCostValuation(data) {
  return request({
    url: '/api/demo/erp_cost_valuation',
    method: 'post',
    data
  })
}
export function updateErpCostValuation(id, data) {
  return request({
    url: '/api/demo/erp_cost_valuation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostValuation(id) {
  return request({
    url: `/api/demo/erp_cost_valuation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
