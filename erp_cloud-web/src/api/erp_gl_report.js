import request, { toPageData } from '@/utils/request'

// 财务报表接口：erp_gl_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlReportList(params) {
  return request({
    url: '/api/demo/erp_gl_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlReport(params) {
  return request({
    url: '/api/demo/erp_gl_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlReportDetail(id) {
  return request({
    url: `/api/demo/erp_gl_report/${id}`,
    method: 'get'
  })
}
export function createErpGlReport(data) {
  return request({
    url: '/api/demo/erp_gl_report',
    method: 'post',
    data
  })
}
export function updateErpGlReport(id, data) {
  return request({
    url: '/api/demo/erp_gl_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlReport(id) {
  return request({
    url: `/api/demo/erp_gl_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
