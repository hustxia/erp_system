import request, { toPageData } from '@/utils/request'

// 销售漏斗接口：erp_crm_forecast（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmForecastList(params) {
  return request({
    url: '/api/demo/erp_crm_forecast/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmForecast(params) {
  return request({
    url: '/api/demo/erp_crm_forecast/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmForecastDetail(id) {
  return request({
    url: `/api/demo/erp_crm_forecast/${id}`,
    method: 'get'
  })
}
export function createErpCrmForecast(data) {
  return request({
    url: '/api/demo/erp_crm_forecast',
    method: 'post',
    data
  })
}
export function updateErpCrmForecast(id, data) {
  return request({
    url: '/api/demo/erp_crm_forecast',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmForecast(id) {
  return request({
    url: `/api/demo/erp_crm_forecast/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
