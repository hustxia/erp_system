import request, { toPageData } from '@/utils/request'

// 排班表接口：erp_hr_schedule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrScheduleList(params) {
  return request({
    url: '/api/demo/erp_hr_schedule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrSchedule(params) {
  return request({
    url: '/api/demo/erp_hr_schedule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrScheduleDetail(id) {
  return request({
    url: `/api/demo/erp_hr_schedule/${id}`,
    method: 'get'
  })
}
export function createErpHrSchedule(data) {
  return request({
    url: '/api/demo/erp_hr_schedule',
    method: 'post',
    data
  })
}
export function updateErpHrSchedule(id, data) {
  return request({
    url: '/api/demo/erp_hr_schedule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrSchedule(id) {
  return request({
    url: `/api/demo/erp_hr_schedule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
