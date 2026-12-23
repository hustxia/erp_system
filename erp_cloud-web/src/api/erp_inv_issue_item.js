import request, { toPageData } from '@/utils/request'

// 领料明细接口：erp_inv_issue_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvIssueItemList(params) {
  return request({
    url: '/api/demo/erp_inv_issue_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvIssueItem(params) {
  return request({
    url: '/api/demo/erp_inv_issue_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvIssueItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_issue_item/${id}`,
    method: 'get'
  })
}
export function createErpInvIssueItem(data) {
  return request({
    url: '/api/demo/erp_inv_issue_item',
    method: 'post',
    data
  })
}
export function updateErpInvIssueItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_issue_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvIssueItem(id) {
  return request({
    url: `/api/demo/erp_inv_issue_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
