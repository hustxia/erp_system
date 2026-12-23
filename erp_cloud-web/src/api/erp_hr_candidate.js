import request, { toPageData } from '@/utils/request'

// 候选人接口：erp_hr_candidate（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrCandidateList(params) {
  return request({
    url: '/api/demo/erp_hr_candidate/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrCandidate(params) {
  return request({
    url: '/api/demo/erp_hr_candidate/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrCandidateDetail(id) {
  return request({
    url: `/api/demo/erp_hr_candidate/${id}`,
    method: 'get'
  })
}
export function createErpHrCandidate(data) {
  return request({
    url: '/api/demo/erp_hr_candidate',
    method: 'post',
    data
  })
}
export function updateErpHrCandidate(id, data) {
  return request({
    url: '/api/demo/erp_hr_candidate',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrCandidate(id) {
  return request({
    url: `/api/demo/erp_hr_candidate/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
