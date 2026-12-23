import request, { toPageData } from '@/utils/request'

// 仓储告警接口：erp_wms_alarm（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsAlarmList(params) {
  return request({
    url: '/api/demo/erp_wms_alarm/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsAlarm(params) {
  return request({
    url: '/api/demo/erp_wms_alarm/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsAlarmDetail(id) {
  return request({
    url: `/api/demo/erp_wms_alarm/${id}`,
    method: 'get'
  })
}
export function createErpWmsAlarm(data) {
  return request({
    url: '/api/demo/erp_wms_alarm',
    method: 'post',
    data
  })
}
export function updateErpWmsAlarm(id, data) {
  return request({
    url: '/api/demo/erp_wms_alarm',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsAlarm(id) {
  return request({
    url: `/api/demo/erp_wms_alarm/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
