import request, { toPageData } from '@/utils/request'

// 计划审批接口：erp_mrp_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpApprovalList(params) {
  return request({
    url: '/api/demo/erp_mrp_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpApproval(params) {
  return request({
    url: '/api/demo/erp_mrp_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_approval/${id}`,
    method: 'get'
  })
}
export function createErpMrpApproval(data) {
  return request({
    url: '/api/demo/erp_mrp_approval',
    method: 'post',
    data
  })
}
export function updateErpMrpApproval(id, data) {
  return request({
    url: '/api/demo/erp_mrp_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpApproval(id) {
  return request({
    url: `/api/demo/erp_mrp_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
