import request, { toPageData } from '@/utils/request'

// 客户信用接口：erp_customer_credit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerCreditList(params) {
  return request({
    url: '/api/demo/erp_customer_credit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerCredit(params) {
  return request({
    url: '/api/demo/erp_customer_credit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerCreditDetail(id) {
  return request({
    url: `/api/demo/erp_customer_credit/${id}`,
    method: 'get'
  })
}
export function createErpCustomerCredit(data) {
  return request({
    url: '/api/demo/erp_customer_credit',
    method: 'post',
    data
  })
}
export function updateErpCustomerCredit(id, data) {
  return request({
    url: '/api/demo/erp_customer_credit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerCredit(id) {
  return request({
    url: `/api/demo/erp_customer_credit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
