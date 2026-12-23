import request, { toPageData } from '@/utils/request'

// 工艺审批接口：erp_routing_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRoutingApprovalList(params) {
  return request({
    url: '/api/demo/erp_routing_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRoutingApproval(params) {
  return request({
    url: '/api/demo/erp_routing_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRoutingApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_routing_approval/${id}`,
    method: 'get'
  })
}
export function createErpRoutingApproval(data) {
  return request({
    url: '/api/demo/erp_routing_approval',
    method: 'post',
    data
  })
}
export function updateErpRoutingApproval(id, data) {
  return request({
    url: '/api/demo/erp_routing_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRoutingApproval(id) {
  return request({
    url: `/api/demo/erp_routing_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
