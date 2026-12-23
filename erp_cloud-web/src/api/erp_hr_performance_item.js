import request, { toPageData } from '@/utils/request'

// 考核明细接口：erp_hr_performance_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPerformanceItemList(params) {
  return request({
    url: '/api/demo/erp_hr_performance_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPerformanceItem(params) {
  return request({
    url: '/api/demo/erp_hr_performance_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPerformanceItemDetail(id) {
  return request({
    url: `/api/demo/erp_hr_performance_item/${id}`,
    method: 'get'
  })
}
export function createErpHrPerformanceItem(data) {
  return request({
    url: '/api/demo/erp_hr_performance_item',
    method: 'post',
    data
  })
}
export function updateErpHrPerformanceItem(id, data) {
  return request({
    url: '/api/demo/erp_hr_performance_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPerformanceItem(id) {
  return request({
    url: `/api/demo/erp_hr_performance_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
