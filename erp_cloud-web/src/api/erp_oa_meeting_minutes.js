import request, { toPageData } from '@/utils/request'

// 会议纪要接口：erp_oa_meeting_minutes（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaMeetingMinutesList(params) {
  return request({
    url: '/api/demo/erp_oa_meeting_minutes/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaMeetingMinutes(params) {
  return request({
    url: '/api/demo/erp_oa_meeting_minutes/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaMeetingMinutesDetail(id) {
  return request({
    url: `/api/demo/erp_oa_meeting_minutes/${id}`,
    method: 'get'
  })
}
export function createErpOaMeetingMinutes(data) {
  return request({
    url: '/api/demo/erp_oa_meeting_minutes',
    method: 'post',
    data
  })
}
export function updateErpOaMeetingMinutes(id, data) {
  return request({
    url: '/api/demo/erp_oa_meeting_minutes',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaMeetingMinutes(id) {
  return request({
    url: `/api/demo/erp_oa_meeting_minutes/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
