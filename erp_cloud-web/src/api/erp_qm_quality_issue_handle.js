import request, { toPageData } from '@/utils/request'

// 异常处理接口：erp_qm_quality_issue_handle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmQualityIssueHandleList(params) {
  return request({
    url: '/api/demo/erp_qm_quality_issue_handle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmQualityIssueHandle(params) {
  return request({
    url: '/api/demo/erp_qm_quality_issue_handle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmQualityIssueHandleDetail(id) {
  return request({
    url: `/api/demo/erp_qm_quality_issue_handle/${id}`,
    method: 'get'
  })
}
export function createErpQmQualityIssueHandle(data) {
  return request({
    url: '/api/demo/erp_qm_quality_issue_handle',
    method: 'post',
    data
  })
}
export function updateErpQmQualityIssueHandle(id, data) {
  return request({
    url: '/api/demo/erp_qm_quality_issue_handle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmQualityIssueHandle(id) {
  return request({
    url: `/api/demo/erp_qm_quality_issue_handle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
