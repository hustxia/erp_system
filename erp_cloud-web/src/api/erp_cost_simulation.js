import request, { toPageData } from '@/utils/request'

// 成本模拟接口：erp_cost_simulation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostSimulationList(params) {
  return request({
    url: '/api/demo/erp_cost_simulation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostSimulation(params) {
  return request({
    url: '/api/demo/erp_cost_simulation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostSimulationDetail(id) {
  return request({
    url: `/api/demo/erp_cost_simulation/${id}`,
    method: 'get'
  })
}
export function createErpCostSimulation(data) {
  return request({
    url: '/api/demo/erp_cost_simulation',
    method: 'post',
    data
  })
}
export function updateErpCostSimulation(id, data) {
  return request({
    url: '/api/demo/erp_cost_simulation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostSimulation(id) {
  return request({
    url: `/api/demo/erp_cost_simulation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
