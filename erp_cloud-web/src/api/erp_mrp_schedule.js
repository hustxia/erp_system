import request, { toPageData } from '@/utils/request'

// 排程单接口：erp_mrp_schedule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpScheduleList(params) {
  return request({
    url: '/api/demo/erp_mrp_schedule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpSchedule(params) {
  return request({
    url: '/api/demo/erp_mrp_schedule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpScheduleDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_schedule/${id}`,
    method: 'get'
  })
}
export function createErpMrpSchedule(data) {
  return request({
    url: '/api/demo/erp_mrp_schedule',
    method: 'post',
    data
  })
}
export function updateErpMrpSchedule(id, data) {
  return request({
    url: '/api/demo/erp_mrp_schedule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpSchedule(id) {
  return request({
    url: `/api/demo/erp_mrp_schedule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
