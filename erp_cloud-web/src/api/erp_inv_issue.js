import request, { toPageData } from '@/utils/request'

// 领料单接口：erp_inv_issue（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvIssueList(params) {
  return request({
    url: '/api/demo/erp_inv_issue/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvIssue(params) {
  return request({
    url: '/api/demo/erp_inv_issue/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvIssueDetail(id) {
  return request({
    url: `/api/demo/erp_inv_issue/${id}`,
    method: 'get'
  })
}
export function createErpInvIssue(data) {
  return request({
    url: '/api/demo/erp_inv_issue',
    method: 'post',
    data
  })
}
export function updateErpInvIssue(id, data) {
  return request({
    url: '/api/demo/erp_inv_issue',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvIssue(id) {
  return request({
    url: `/api/demo/erp_inv_issue/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
