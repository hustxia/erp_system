import request, { toPageData } from '@/utils/request'

// 面试记录接口：erp_hr_interview（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrInterviewList(params) {
  return request({
    url: '/api/demo/erp_hr_interview/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrInterview(params) {
  return request({
    url: '/api/demo/erp_hr_interview/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrInterviewDetail(id) {
  return request({
    url: `/api/demo/erp_hr_interview/${id}`,
    method: 'get'
  })
}
export function createErpHrInterview(data) {
  return request({
    url: '/api/demo/erp_hr_interview',
    method: 'post',
    data
  })
}
export function updateErpHrInterview(id, data) {
  return request({
    url: '/api/demo/erp_hr_interview',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrInterview(id) {
  return request({
    url: `/api/demo/erp_hr_interview/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
