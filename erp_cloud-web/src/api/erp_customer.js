import request, { toPageData } from '@/utils/request'

// 客户档案接口：erp_customer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerList(params) {
  return request({
    url: '/api/demo/erp_customer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomer(params) {
  return request({
    url: '/api/demo/erp_customer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerDetail(id) {
  return request({
    url: `/api/demo/erp_customer/${id}`,
    method: 'get'
  })
}
export function createErpCustomer(data) {
  return request({
    url: '/api/demo/erp_customer',
    method: 'post',
    data
  })
}
export function updateErpCustomer(id, data) {
  return request({
    url: '/api/demo/erp_customer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomer(id) {
  return request({
    url: `/api/demo/erp_customer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
