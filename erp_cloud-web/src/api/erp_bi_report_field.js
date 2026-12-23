import request, { toPageData } from '@/utils/request'

// 报表字段接口：erp_bi_report_field（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiReportFieldList(params) {
  return request({
    url: '/api/demo/erp_bi_report_field/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiReportFieldOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_report_field/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiReportField(params) {
  return request({
    url: '/api/demo/erp_bi_report_field/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiReportFieldDetail(id) {
  return request({
    url: `/api/demo/erp_bi_report_field/${id}`,
    method: 'get'
  })
}
export function createErpBiReportField(data) {
  return request({
    url: '/api/demo/erp_bi_report_field',
    method: 'post',
    data
  })
}
export function updateErpBiReportField(id, data) {
  return request({
    url: '/api/demo/erp_bi_report_field',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiReportField(id) {
  return request({
    url: `/api/demo/erp_bi_report_field/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
