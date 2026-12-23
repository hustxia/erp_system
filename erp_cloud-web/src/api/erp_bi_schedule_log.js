import request, { toPageData } from '@/utils/request'

// 调度日志接口：erp_bi_schedule_log（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiScheduleLogList(params) {
  return request({
    url: '/api/demo/erp_bi_schedule_log/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiScheduleLogOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_schedule_log/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiScheduleLog(params) {
  return request({
    url: '/api/demo/erp_bi_schedule_log/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiScheduleLogDetail(id) {
  return request({
    url: `/api/demo/erp_bi_schedule_log/${id}`,
    method: 'get'
  })
}
export function createErpBiScheduleLog(data) {
  return request({
    url: '/api/demo/erp_bi_schedule_log',
    method: 'post',
    data
  })
}
export function updateErpBiScheduleLog(id, data) {
  return request({
    url: '/api/demo/erp_bi_schedule_log',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiScheduleLog(id) {
  return request({
    url: `/api/demo/erp_bi_schedule_log/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
