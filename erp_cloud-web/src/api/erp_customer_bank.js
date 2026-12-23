import request, { toPageData } from '@/utils/request'

// 客户银行接口：erp_customer_bank（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerBankList(params) {
  return request({
    url: '/api/demo/erp_customer_bank/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerBank(params) {
  return request({
    url: '/api/demo/erp_customer_bank/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerBankDetail(id) {
  return request({
    url: `/api/demo/erp_customer_bank/${id}`,
    method: 'get'
  })
}
export function createErpCustomerBank(data) {
  return request({
    url: '/api/demo/erp_customer_bank',
    method: 'post',
    data
  })
}
export function updateErpCustomerBank(id, data) {
  return request({
    url: '/api/demo/erp_customer_bank',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerBank(id) {
  return request({
    url: `/api/demo/erp_customer_bank/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
