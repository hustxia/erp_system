import request, { toPageData } from '@/utils/request'

// 工单异常接口：erp_wo_issue（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoIssueList(params) {
  return request({
    url: '/api/demo/erp_wo_issue/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoIssue(params) {
  return request({
    url: '/api/demo/erp_wo_issue/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoIssueDetail(id) {
  return request({
    url: `/api/demo/erp_wo_issue/${id}`,
    method: 'get'
  })
}
export function createErpWoIssue(data) {
  return request({
    url: '/api/demo/erp_wo_issue',
    method: 'post',
    data
  })
}
export function updateErpWoIssue(id, data) {
  return request({
    url: '/api/demo/erp_wo_issue',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoIssue(id) {
  return request({
    url: `/api/demo/erp_wo_issue/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
