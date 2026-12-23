import request, { toPageData } from '@/utils/request'

// 设备告警接口：erp_em_alarm（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmAlarmList(params) {
  return request({
    url: '/api/demo/erp_em_alarm/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmAlarm(params) {
  return request({
    url: '/api/demo/erp_em_alarm/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmAlarmDetail(id) {
  return request({
    url: `/api/demo/erp_em_alarm/${id}`,
    method: 'get'
  })
}
export function createErpEmAlarm(data) {
  return request({
    url: '/api/demo/erp_em_alarm',
    method: 'post',
    data
  })
}
export function updateErpEmAlarm(id, data) {
  return request({
    url: '/api/demo/erp_em_alarm',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmAlarm(id) {
  return request({
    url: `/api/demo/erp_em_alarm/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
