import request, { toPageData } from '@/utils/request'

// 审批单接口：erp_oa_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaApprovalList(params) {
  return request({
    url: '/api/demo/erp_oa_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaApproval(params) {
  return request({
    url: '/api/demo/erp_oa_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_oa_approval/${id}`,
    method: 'get'
  })
}
export function createErpOaApproval(data) {
  return request({
    url: '/api/demo/erp_oa_approval',
    method: 'post',
    data
  })
}
export function updateErpOaApproval(id, data) {
  return request({
    url: '/api/demo/erp_oa_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaApproval(id) {
  return request({
    url: `/api/demo/erp_oa_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
