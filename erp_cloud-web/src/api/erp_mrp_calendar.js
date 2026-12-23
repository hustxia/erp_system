import request, { toPageData } from '@/utils/request'

// 计划日历接口：erp_mrp_calendar（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpCalendarList(params) {
  return request({
    url: '/api/demo/erp_mrp_calendar/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpCalendar(params) {
  return request({
    url: '/api/demo/erp_mrp_calendar/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpCalendarDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_calendar/${id}`,
    method: 'get'
  })
}
export function createErpMrpCalendar(data) {
  return request({
    url: '/api/demo/erp_mrp_calendar',
    method: 'post',
    data
  })
}
export function updateErpMrpCalendar(id, data) {
  return request({
    url: '/api/demo/erp_mrp_calendar',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpCalendar(id) {
  return request({
    url: `/api/demo/erp_mrp_calendar/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
