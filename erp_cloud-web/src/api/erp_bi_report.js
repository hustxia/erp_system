import request, { toPageData } from '@/utils/request'

// 报表目录接口：erp_bi_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiReportList(params) {
  return request({
    url: '/api/demo/erp_bi_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiReportOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_report/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiReport(params) {
  return request({
    url: '/api/demo/erp_bi_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiReportDetail(id) {
  return request({
    url: `/api/demo/erp_bi_report/${id}`,
    method: 'get'
  })
}
export function createErpBiReport(data) {
  return request({
    url: '/api/demo/erp_bi_report',
    method: 'post',
    data
  })
}
export function updateErpBiReport(id, data) {
  return request({
    url: '/api/demo/erp_bi_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiReport(id) {
  return request({
    url: `/api/demo/erp_bi_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
