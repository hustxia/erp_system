import request, { toPageData } from '@/utils/request'

// 客户投诉接口：erp_customer_complaint（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerComplaintList(params) {
  return request({
    url: '/api/demo/erp_customer_complaint/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerComplaint(params) {
  return request({
    url: '/api/demo/erp_customer_complaint/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerComplaintDetail(id) {
  return request({
    url: `/api/demo/erp_customer_complaint/${id}`,
    method: 'get'
  })
}
export function createErpCustomerComplaint(data) {
  return request({
    url: '/api/demo/erp_customer_complaint',
    method: 'post',
    data
  })
}
export function updateErpCustomerComplaint(id, data) {
  return request({
    url: '/api/demo/erp_customer_complaint',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerComplaint(id) {
  return request({
    url: `/api/demo/erp_customer_complaint/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
