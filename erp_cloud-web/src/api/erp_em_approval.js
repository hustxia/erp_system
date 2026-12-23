import request, { toPageData } from '@/utils/request'

// 设备审批接口：erp_em_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmApprovalList(params) {
  return request({
    url: '/api/demo/erp_em_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmApproval(params) {
  return request({
    url: '/api/demo/erp_em_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_em_approval/${id}`,
    method: 'get'
  })
}
export function createErpEmApproval(data) {
  return request({
    url: '/api/demo/erp_em_approval',
    method: 'post',
    data
  })
}
export function updateErpEmApproval(id, data) {
  return request({
    url: '/api/demo/erp_em_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmApproval(id) {
  return request({
    url: `/api/demo/erp_em_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
