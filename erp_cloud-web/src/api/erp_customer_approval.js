import request, { toPageData } from '@/utils/request'

// 客户准入审批接口：erp_customer_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerApprovalList(params) {
  return request({
    url: '/api/demo/erp_customer_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerApproval(params) {
  return request({
    url: '/api/demo/erp_customer_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_customer_approval/${id}`,
    method: 'get'
  })
}
export function createErpCustomerApproval(data) {
  return request({
    url: '/api/demo/erp_customer_approval',
    method: 'post',
    data
  })
}
export function updateErpCustomerApproval(id, data) {
  return request({
    url: '/api/demo/erp_customer_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerApproval(id) {
  return request({
    url: `/api/demo/erp_customer_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
