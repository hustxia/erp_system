import request, { toPageData } from '@/utils/request'

// 客户税务信息接口：erp_customer_tax（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerTaxList(params) {
  return request({
    url: '/api/demo/erp_customer_tax/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerTax(params) {
  return request({
    url: '/api/demo/erp_customer_tax/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerTaxDetail(id) {
  return request({
    url: `/api/demo/erp_customer_tax/${id}`,
    method: 'get'
  })
}
export function createErpCustomerTax(data) {
  return request({
    url: '/api/demo/erp_customer_tax',
    method: 'post',
    data
  })
}
export function updateErpCustomerTax(id, data) {
  return request({
    url: '/api/demo/erp_customer_tax',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerTax(id) {
  return request({
    url: `/api/demo/erp_customer_tax/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
