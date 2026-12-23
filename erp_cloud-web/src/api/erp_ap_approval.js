import request, { toPageData } from '@/utils/request'

// 应付审批接口：erp_ap_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApApprovalList(params) {
  return request({
    url: '/api/demo/erp_ap_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApApproval(params) {
  return request({
    url: '/api/demo/erp_ap_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_ap_approval/${id}`,
    method: 'get'
  })
}
export function createErpApApproval(data) {
  return request({
    url: '/api/demo/erp_ap_approval',
    method: 'post',
    data
  })
}
export function updateErpApApproval(id, data) {
  return request({
    url: '/api/demo/erp_ap_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApApproval(id) {
  return request({
    url: `/api/demo/erp_ap_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
