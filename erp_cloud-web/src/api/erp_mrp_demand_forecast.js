import request, { toPageData } from '@/utils/request'

// 需求预测明细接口：erp_mrp_demand_forecast（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpDemandForecastList(params) {
  return request({
    url: '/api/demo/erp_mrp_demand_forecast/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpDemandForecast(params) {
  return request({
    url: '/api/demo/erp_mrp_demand_forecast/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpDemandForecastDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_demand_forecast/${id}`,
    method: 'get'
  })
}
export function createErpMrpDemandForecast(data) {
  return request({
    url: '/api/demo/erp_mrp_demand_forecast',
    method: 'post',
    data
  })
}
export function updateErpMrpDemandForecast(id, data) {
  return request({
    url: '/api/demo/erp_mrp_demand_forecast',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpDemandForecast(id) {
  return request({
    url: `/api/demo/erp_mrp_demand_forecast/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
