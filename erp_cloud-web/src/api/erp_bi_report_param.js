import request, { toPageData } from '@/utils/request'

// 报表参数接口：erp_bi_report_param（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiReportParamList(params) {
  return request({
    url: '/api/demo/erp_bi_report_param/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiReportParamOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_report_param/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiReportParam(params) {
  return request({
    url: '/api/demo/erp_bi_report_param/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiReportParamDetail(id) {
  return request({
    url: `/api/demo/erp_bi_report_param/${id}`,
    method: 'get'
  })
}
export function createErpBiReportParam(data) {
  return request({
    url: '/api/demo/erp_bi_report_param',
    method: 'post',
    data
  })
}
export function updateErpBiReportParam(id, data) {
  return request({
    url: '/api/demo/erp_bi_report_param',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiReportParam(id) {
  return request({
    url: `/api/demo/erp_bi_report_param/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
