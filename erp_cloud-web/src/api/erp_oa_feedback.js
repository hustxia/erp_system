import request, { toPageData } from '@/utils/request'

// 意见反馈接口：erp_oa_feedback（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFeedbackList(params) {
  return request({
    url: '/api/demo/erp_oa_feedback/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFeedback(params) {
  return request({
    url: '/api/demo/erp_oa_feedback/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFeedbackDetail(id) {
  return request({
    url: `/api/demo/erp_oa_feedback/${id}`,
    method: 'get'
  })
}
export function createErpOaFeedback(data) {
  return request({
    url: '/api/demo/erp_oa_feedback',
    method: 'post',
    data
  })
}
export function updateErpOaFeedback(id, data) {
  return request({
    url: '/api/demo/erp_oa_feedback',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFeedback(id) {
  return request({
    url: `/api/demo/erp_oa_feedback/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
