import request, { toPageData } from '@/utils/request'

// 资源日历接口：erp_resource_calendar（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpResourceCalendarList(params) {
  return request({
    url: '/api/demo/erp_resource_calendar/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpResourceCalendar(params) {
  return request({
    url: '/api/demo/erp_resource_calendar/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpResourceCalendarDetail(id) {
  return request({
    url: `/api/demo/erp_resource_calendar/${id}`,
    method: 'get'
  })
}
export function createErpResourceCalendar(data) {
  return request({
    url: '/api/demo/erp_resource_calendar',
    method: 'post',
    data
  })
}
export function updateErpResourceCalendar(id, data) {
  return request({
    url: '/api/demo/erp_resource_calendar',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpResourceCalendar(id) {
  return request({
    url: `/api/demo/erp_resource_calendar/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
