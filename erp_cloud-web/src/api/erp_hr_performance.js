import request, { toPageData } from '@/utils/request'

// 绩效考核接口：erp_hr_performance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPerformanceList(params) {
  return request({
    url: '/api/demo/erp_hr_performance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPerformance(params) {
  return request({
    url: '/api/demo/erp_hr_performance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPerformanceDetail(id) {
  return request({
    url: `/api/demo/erp_hr_performance/${id}`,
    method: 'get'
  })
}
export function createErpHrPerformance(data) {
  return request({
    url: '/api/demo/erp_hr_performance',
    method: 'post',
    data
  })
}
export function updateErpHrPerformance(id, data) {
  return request({
    url: '/api/demo/erp_hr_performance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPerformance(id) {
  return request({
    url: `/api/demo/erp_hr_performance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
