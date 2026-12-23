import request, { toPageData } from '@/utils/request'

// 定时调度接口：erp_bi_schedule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiScheduleList(params) {
  return request({
    url: '/api/demo/erp_bi_schedule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiScheduleOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_schedule/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiSchedule(params) {
  return request({
    url: '/api/demo/erp_bi_schedule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiScheduleDetail(id) {
  return request({
    url: `/api/demo/erp_bi_schedule/${id}`,
    method: 'get'
  })
}
export function createErpBiSchedule(data) {
  return request({
    url: '/api/demo/erp_bi_schedule',
    method: 'post',
    data
  })
}
export function updateErpBiSchedule(id, data) {
  return request({
    url: '/api/demo/erp_bi_schedule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiSchedule(id) {
  return request({
    url: `/api/demo/erp_bi_schedule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
