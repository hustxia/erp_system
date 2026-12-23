import request, { toPageData } from '@/utils/request'

// 客户退货记录接口：erp_customer_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerReturnList(params) {
  return request({
    url: '/api/demo/erp_customer_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerReturn(params) {
  return request({
    url: '/api/demo/erp_customer_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerReturnDetail(id) {
  return request({
    url: `/api/demo/erp_customer_return/${id}`,
    method: 'get'
  })
}
export function createErpCustomerReturn(data) {
  return request({
    url: '/api/demo/erp_customer_return',
    method: 'post',
    data
  })
}
export function updateErpCustomerReturn(id, data) {
  return request({
    url: '/api/demo/erp_customer_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerReturn(id) {
  return request({
    url: `/api/demo/erp_customer_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
