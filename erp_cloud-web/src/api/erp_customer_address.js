import request, { toPageData } from '@/utils/request'

// 客户地址接口：erp_customer_address（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerAddressList(params) {
  return request({
    url: '/api/demo/erp_customer_address/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerAddress(params) {
  return request({
    url: '/api/demo/erp_customer_address/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerAddressDetail(id) {
  return request({
    url: `/api/demo/erp_customer_address/${id}`,
    method: 'get'
  })
}
export function createErpCustomerAddress(data) {
  return request({
    url: '/api/demo/erp_customer_address',
    method: 'post',
    data
  })
}
export function updateErpCustomerAddress(id, data) {
  return request({
    url: '/api/demo/erp_customer_address',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerAddress(id) {
  return request({
    url: `/api/demo/erp_customer_address/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
