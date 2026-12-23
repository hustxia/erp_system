import request, { toPageData } from '@/utils/request'

// 应付报表接口：erp_ap_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApReportList(params) {
  return request({
    url: '/api/demo/erp_ap_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApReport(params) {
  return request({
    url: '/api/demo/erp_ap_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApReportDetail(id) {
  return request({
    url: `/api/demo/erp_ap_report/${id}`,
    method: 'get'
  })
}
export function createErpApReport(data) {
  return request({
    url: '/api/demo/erp_ap_report',
    method: 'post',
    data
  })
}
export function updateErpApReport(id, data) {
  return request({
    url: '/api/demo/erp_ap_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApReport(id) {
  return request({
    url: `/api/demo/erp_ap_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
