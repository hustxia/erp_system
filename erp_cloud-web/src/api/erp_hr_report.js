import request, { toPageData } from '@/utils/request'

// 人事报表接口：erp_hr_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrReportList(params) {
  return request({
    url: '/api/demo/erp_hr_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrReport(params) {
  return request({
    url: '/api/demo/erp_hr_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrReportDetail(id) {
  return request({
    url: `/api/demo/erp_hr_report/${id}`,
    method: 'get'
  })
}
export function createErpHrReport(data) {
  return request({
    url: '/api/demo/erp_hr_report',
    method: 'post',
    data
  })
}
export function updateErpHrReport(id, data) {
  return request({
    url: '/api/demo/erp_hr_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrReport(id) {
  return request({
    url: `/api/demo/erp_hr_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
