import request, { toPageData } from '@/utils/request'

// 客户专属价接口：erp_so_customer_price（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoCustomerPriceList(params) {
  return request({
    url: '/api/demo/erp_so_customer_price/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoCustomerPrice(params) {
  return request({
    url: '/api/demo/erp_so_customer_price/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoCustomerPriceDetail(id) {
  return request({
    url: `/api/demo/erp_so_customer_price/${id}`,
    method: 'get'
  })
}
export function createErpSoCustomerPrice(data) {
  return request({
    url: '/api/demo/erp_so_customer_price',
    method: 'post',
    data
  })
}
export function updateErpSoCustomerPrice(id, data) {
  return request({
    url: '/api/demo/erp_so_customer_price',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoCustomerPrice(id) {
  return request({
    url: `/api/demo/erp_so_customer_price/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
