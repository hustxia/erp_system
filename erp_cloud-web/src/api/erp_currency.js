import request, { toPageData } from '@/utils/request'

// 币种档案接口：erp_currency（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCurrencyList(params) {
  return request({
    url: '/api/demo/erp_currency/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCurrency(params) {
  return request({
    url: '/api/demo/erp_currency/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCurrencyDetail(id) {
  return request({
    url: `/api/demo/erp_currency/${id}`,
    method: 'get'
  })
}
export function createErpCurrency(data) {
  return request({
    url: '/api/demo/erp_currency',
    method: 'post',
    data
  })
}
export function updateErpCurrency(id, data) {
  return request({
    url: '/api/demo/erp_currency',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCurrency(id) {
  return request({
    url: `/api/demo/erp_currency/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
