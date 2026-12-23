import request, { toPageData } from '@/utils/request'

// 预测明细接口：erp_mrp_forecast_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpForecastItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_forecast_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpForecastItem(params) {
  return request({
    url: '/api/demo/erp_mrp_forecast_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpForecastItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_forecast_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpForecastItem(data) {
  return request({
    url: '/api/demo/erp_mrp_forecast_item',
    method: 'post',
    data
  })
}
export function updateErpMrpForecastItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_forecast_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpForecastItem(id) {
  return request({
    url: `/api/demo/erp_mrp_forecast_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
