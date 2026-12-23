import request, { toPageData } from '@/utils/request'

// 工作日历接口：erp_work_calendar（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWorkCalendarList(params) {
  return request({
    url: '/api/demo/erp_work_calendar/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWorkCalendar(params) {
  return request({
    url: '/api/demo/erp_work_calendar/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWorkCalendarDetail(id) {
  return request({
    url: `/api/demo/erp_work_calendar/${id}`,
    method: 'get'
  })
}
export function createErpWorkCalendar(data) {
  return request({
    url: '/api/demo/erp_work_calendar',
    method: 'post',
    data
  })
}
export function updateErpWorkCalendar(id, data) {
  return request({
    url: '/api/demo/erp_work_calendar',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWorkCalendar(id) {
  return request({
    url: `/api/demo/erp_work_calendar/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
