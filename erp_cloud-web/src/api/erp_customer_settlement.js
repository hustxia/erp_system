import request, { toPageData } from '@/utils/request'

// 客户结算方式接口：erp_customer_settlement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerSettlementList(params) {
  return request({
    url: '/api/demo/erp_customer_settlement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerSettlement(params) {
  return request({
    url: '/api/demo/erp_customer_settlement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerSettlementDetail(id) {
  return request({
    url: `/api/demo/erp_customer_settlement/${id}`,
    method: 'get'
  })
}
export function createErpCustomerSettlement(data) {
  return request({
    url: '/api/demo/erp_customer_settlement',
    method: 'post',
    data
  })
}
export function updateErpCustomerSettlement(id, data) {
  return request({
    url: '/api/demo/erp_customer_settlement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerSettlement(id) {
  return request({
    url: `/api/demo/erp_customer_settlement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
