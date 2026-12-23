import request, { toPageData } from '@/utils/request'

// 客户拜访接口：erp_customer_visit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerVisitList(params) {
  return request({
    url: '/api/demo/erp_customer_visit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerVisit(params) {
  return request({
    url: '/api/demo/erp_customer_visit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerVisitDetail(id) {
  return request({
    url: `/api/demo/erp_customer_visit/${id}`,
    method: 'get'
  })
}
export function createErpCustomerVisit(data) {
  return request({
    url: '/api/demo/erp_customer_visit',
    method: 'post',
    data
  })
}
export function updateErpCustomerVisit(id, data) {
  return request({
    url: '/api/demo/erp_customer_visit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerVisit(id) {
  return request({
    url: `/api/demo/erp_customer_visit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
