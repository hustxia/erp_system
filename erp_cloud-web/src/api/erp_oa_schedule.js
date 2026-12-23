import request, { toPageData } from '@/utils/request'

// 日程安排接口：erp_oa_schedule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaScheduleList(params) {
  return request({
    url: '/api/demo/erp_oa_schedule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaSchedule(params) {
  return request({
    url: '/api/demo/erp_oa_schedule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaScheduleDetail(id) {
  return request({
    url: `/api/demo/erp_oa_schedule/${id}`,
    method: 'get'
  })
}
export function createErpOaSchedule(data) {
  return request({
    url: '/api/demo/erp_oa_schedule',
    method: 'post',
    data
  })
}
export function updateErpOaSchedule(id, data) {
  return request({
    url: '/api/demo/erp_oa_schedule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaSchedule(id) {
  return request({
    url: `/api/demo/erp_oa_schedule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
