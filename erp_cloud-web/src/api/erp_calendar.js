import request, { toPageData } from '@/utils/request'

// 业务日历接口：erp_calendar（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCalendarList(params) {
  return request({
    url: '/api/demo/erp_calendar/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCalendar(params) {
  return request({
    url: '/api/demo/erp_calendar/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCalendarDetail(id) {
  return request({
    url: `/api/demo/erp_calendar/${id}`,
    method: 'get'
  })
}
export function createErpCalendar(data) {
  return request({
    url: '/api/demo/erp_calendar',
    method: 'post',
    data
  })
}
export function updateErpCalendar(id, data) {
  return request({
    url: '/api/demo/erp_calendar',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCalendar(id) {
  return request({
    url: `/api/demo/erp_calendar/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
