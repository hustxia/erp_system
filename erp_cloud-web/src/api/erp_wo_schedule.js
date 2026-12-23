import request, { toPageData } from '@/utils/request'

// 工单排程接口：erp_wo_schedule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoScheduleList(params) {
  return request({
    url: '/api/demo/erp_wo_schedule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoSchedule(params) {
  return request({
    url: '/api/demo/erp_wo_schedule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoScheduleDetail(id) {
  return request({
    url: `/api/demo/erp_wo_schedule/${id}`,
    method: 'get'
  })
}
export function createErpWoSchedule(data) {
  return request({
    url: '/api/demo/erp_wo_schedule',
    method: 'post',
    data
  })
}
export function updateErpWoSchedule(id, data) {
  return request({
    url: '/api/demo/erp_wo_schedule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoSchedule(id) {
  return request({
    url: `/api/demo/erp_wo_schedule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
