import request, { toPageData } from '@/utils/request'

// 质量异常接口：erp_qm_quality_issue（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmQualityIssueList(params) {
  return request({
    url: '/api/demo/erp_qm_quality_issue/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmQualityIssue(params) {
  return request({
    url: '/api/demo/erp_qm_quality_issue/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmQualityIssueDetail(id) {
  return request({
    url: `/api/demo/erp_qm_quality_issue/${id}`,
    method: 'get'
  })
}
export function createErpQmQualityIssue(data) {
  return request({
    url: '/api/demo/erp_qm_quality_issue',
    method: 'post',
    data
  })
}
export function updateErpQmQualityIssue(id, data) {
  return request({
    url: '/api/demo/erp_qm_quality_issue',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmQualityIssue(id) {
  return request({
    url: `/api/demo/erp_qm_quality_issue/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
