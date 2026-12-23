import request, { toPageData } from '@/utils/request'

// 期间报表接口：erp_gl_period_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlPeriodReportList(params) {
  return request({
    url: '/api/demo/erp_gl_period_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlPeriodReport(params) {
  return request({
    url: '/api/demo/erp_gl_period_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlPeriodReportDetail(id) {
  return request({
    url: `/api/demo/erp_gl_period_report/${id}`,
    method: 'get'
  })
}
export function createErpGlPeriodReport(data) {
  return request({
    url: '/api/demo/erp_gl_period_report',
    method: 'post',
    data
  })
}
export function updateErpGlPeriodReport(id, data) {
  return request({
    url: '/api/demo/erp_gl_period_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlPeriodReport(id) {
  return request({
    url: `/api/demo/erp_gl_period_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
