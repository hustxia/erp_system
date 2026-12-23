import request, { toPageData } from '@/utils/request'

// 客户余额接口：erp_ar_customer_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArCustomerBalanceList(params) {
  return request({
    url: '/api/demo/erp_ar_customer_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArCustomerBalance(params) {
  return request({
    url: '/api/demo/erp_ar_customer_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArCustomerBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_ar_customer_balance/${id}`,
    method: 'get'
  })
}
export function createErpArCustomerBalance(data) {
  return request({
    url: '/api/demo/erp_ar_customer_balance',
    method: 'post',
    data
  })
}
export function updateErpArCustomerBalance(id, data) {
  return request({
    url: '/api/demo/erp_ar_customer_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArCustomerBalance(id) {
  return request({
    url: `/api/demo/erp_ar_customer_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
