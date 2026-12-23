import request, { toPageData } from '@/utils/request'

// 资金预测接口：erp_tb_fund_forecast（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFundForecastList(params) {
  return request({
    url: '/api/demo/erp_tb_fund_forecast/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFundForecast(params) {
  return request({
    url: '/api/demo/erp_tb_fund_forecast/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFundForecastDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fund_forecast/${id}`,
    method: 'get'
  })
}
export function createErpTbFundForecast(data) {
  return request({
    url: '/api/demo/erp_tb_fund_forecast',
    method: 'post',
    data
  })
}
export function updateErpTbFundForecast(id, data) {
  return request({
    url: '/api/demo/erp_tb_fund_forecast',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFundForecast(id) {
  return request({
    url: `/api/demo/erp_tb_fund_forecast/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
