import request, { toPageData } from '@/utils/request'

// 客户信用额度接口：erp_customer_credit_limit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerCreditLimitList(params) {
  return request({
    url: '/api/demo/erp_customer_credit_limit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerCreditLimit(params) {
  return request({
    url: '/api/demo/erp_customer_credit_limit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerCreditLimitDetail(id) {
  return request({
    url: `/api/demo/erp_customer_credit_limit/${id}`,
    method: 'get'
  })
}
export function createErpCustomerCreditLimit(data) {
  return request({
    url: '/api/demo/erp_customer_credit_limit',
    method: 'post',
    data
  })
}
export function updateErpCustomerCreditLimit(id, data) {
  return request({
    url: '/api/demo/erp_customer_credit_limit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerCreditLimit(id) {
  return request({
    url: `/api/demo/erp_customer_credit_limit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
