import request, { toPageData } from '@/utils/request'

// 需求预测接口：erp_mrp_forecast（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpForecastList(params) {
  return request({
    url: '/api/demo/erp_mrp_forecast/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpForecast(params) {
  return request({
    url: '/api/demo/erp_mrp_forecast/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpForecastDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_forecast/${id}`,
    method: 'get'
  })
}
export function createErpMrpForecast(data) {
  return request({
    url: '/api/demo/erp_mrp_forecast',
    method: 'post',
    data
  })
}
export function updateErpMrpForecast(id, data) {
  return request({
    url: '/api/demo/erp_mrp_forecast',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpForecast(id) {
  return request({
    url: `/api/demo/erp_mrp_forecast/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
