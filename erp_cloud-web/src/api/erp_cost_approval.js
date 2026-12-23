import request, { toPageData } from '@/utils/request'

// 成本审批接口：erp_cost_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostApprovalList(params) {
  return request({
    url: '/api/demo/erp_cost_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostApproval(params) {
  return request({
    url: '/api/demo/erp_cost_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_cost_approval/${id}`,
    method: 'get'
  })
}
export function createErpCostApproval(data) {
  return request({
    url: '/api/demo/erp_cost_approval',
    method: 'post',
    data
  })
}
export function updateErpCostApproval(id, data) {
  return request({
    url: '/api/demo/erp_cost_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostApproval(id) {
  return request({
    url: `/api/demo/erp_cost_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
