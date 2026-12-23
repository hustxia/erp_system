import request, { toPageData } from '@/utils/request'

// 客户审批接口：erp_crm_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmApprovalList(params) {
  return request({
    url: '/api/demo/erp_crm_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmApproval(params) {
  return request({
    url: '/api/demo/erp_crm_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_crm_approval/${id}`,
    method: 'get'
  })
}
export function createErpCrmApproval(data) {
  return request({
    url: '/api/demo/erp_crm_approval',
    method: 'post',
    data
  })
}
export function updateErpCrmApproval(id, data) {
  return request({
    url: '/api/demo/erp_crm_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmApproval(id) {
  return request({
    url: `/api/demo/erp_crm_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
