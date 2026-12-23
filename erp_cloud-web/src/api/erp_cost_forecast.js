import request, { toPageData } from '@/utils/request'

// 成本预测接口：erp_cost_forecast（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostForecastList(params) {
  return request({
    url: '/api/demo/erp_cost_forecast/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostForecast(params) {
  return request({
    url: '/api/demo/erp_cost_forecast/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostForecastDetail(id) {
  return request({
    url: `/api/demo/erp_cost_forecast/${id}`,
    method: 'get'
  })
}
export function createErpCostForecast(data) {
  return request({
    url: '/api/demo/erp_cost_forecast',
    method: 'post',
    data
  })
}
export function updateErpCostForecast(id, data) {
  return request({
    url: '/api/demo/erp_cost_forecast',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostForecast(id) {
  return request({
    url: `/api/demo/erp_cost_forecast/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
