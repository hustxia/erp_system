import request, { toPageData } from '@/utils/request'

// 客户变更接口：erp_customer_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerChangeList(params) {
  return request({
    url: '/api/demo/erp_customer_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerChange(params) {
  return request({
    url: '/api/demo/erp_customer_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerChangeDetail(id) {
  return request({
    url: `/api/demo/erp_customer_change/${id}`,
    method: 'get'
  })
}
export function createErpCustomerChange(data) {
  return request({
    url: '/api/demo/erp_customer_change',
    method: 'post',
    data
  })
}
export function updateErpCustomerChange(id, data) {
  return request({
    url: '/api/demo/erp_customer_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerChange(id) {
  return request({
    url: `/api/demo/erp_customer_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
