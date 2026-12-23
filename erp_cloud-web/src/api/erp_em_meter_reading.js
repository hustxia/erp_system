import request, { toPageData } from '@/utils/request'

// 仪表读数接口：erp_em_meter_reading（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmMeterReadingList(params) {
  return request({
    url: '/api/demo/erp_em_meter_reading/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmMeterReading(params) {
  return request({
    url: '/api/demo/erp_em_meter_reading/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmMeterReadingDetail(id) {
  return request({
    url: `/api/demo/erp_em_meter_reading/${id}`,
    method: 'get'
  })
}
export function createErpEmMeterReading(data) {
  return request({
    url: '/api/demo/erp_em_meter_reading',
    method: 'post',
    data
  })
}
export function updateErpEmMeterReading(id, data) {
  return request({
    url: '/api/demo/erp_em_meter_reading',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmMeterReading(id) {
  return request({
    url: `/api/demo/erp_em_meter_reading/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
