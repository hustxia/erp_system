import request, { toPageData } from '@/utils/request'

// 存货单价接口：erp_cost_price（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostPriceList(params) {
  return request({
    url: '/api/demo/erp_cost_price/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostPrice(params) {
  return request({
    url: '/api/demo/erp_cost_price/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostPriceDetail(id) {
  return request({
    url: `/api/demo/erp_cost_price/${id}`,
    method: 'get'
  })
}
export function createErpCostPrice(data) {
  return request({
    url: '/api/demo/erp_cost_price',
    method: 'post',
    data
  })
}
export function updateErpCostPrice(id, data) {
  return request({
    url: '/api/demo/erp_cost_price',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostPrice(id) {
  return request({
    url: `/api/demo/erp_cost_price/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
