import request, { toPageData } from '@/utils/request'

// 成本核算单接口：erp_cost_calculate（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostCalculateList(params) {
  return request({
    url: '/api/demo/erp_cost_calculate/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostCalculate(params) {
  return request({
    url: '/api/demo/erp_cost_calculate/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostCalculateDetail(id) {
  return request({
    url: `/api/demo/erp_cost_calculate/${id}`,
    method: 'get'
  })
}
export function createErpCostCalculate(data) {
  return request({
    url: '/api/demo/erp_cost_calculate',
    method: 'post',
    data
  })
}
export function updateErpCostCalculate(id, data) {
  return request({
    url: '/api/demo/erp_cost_calculate',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostCalculate(id) {
  return request({
    url: `/api/demo/erp_cost_calculate/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
