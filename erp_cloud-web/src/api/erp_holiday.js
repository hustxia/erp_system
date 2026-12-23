import request, { toPageData } from '@/utils/request'

// 节假日接口：erp_holiday（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHolidayList(params) {
  return request({
    url: '/api/demo/erp_holiday/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHoliday(params) {
  return request({
    url: '/api/demo/erp_holiday/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHolidayDetail(id) {
  return request({
    url: `/api/demo/erp_holiday/${id}`,
    method: 'get'
  })
}
export function createErpHoliday(data) {
  return request({
    url: '/api/demo/erp_holiday',
    method: 'post',
    data
  })
}
export function updateErpHoliday(id, data) {
  return request({
    url: '/api/demo/erp_holiday',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHoliday(id) {
  return request({
    url: `/api/demo/erp_holiday/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
