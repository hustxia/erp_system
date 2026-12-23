import request, { toPageData } from '@/utils/request'

// 资产报表接口：erp_fa_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaReportList(params) {
  return request({
    url: '/api/demo/erp_fa_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaReport(params) {
  return request({
    url: '/api/demo/erp_fa_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaReportDetail(id) {
  return request({
    url: `/api/demo/erp_fa_report/${id}`,
    method: 'get'
  })
}
export function createErpFaReport(data) {
  return request({
    url: '/api/demo/erp_fa_report',
    method: 'post',
    data
  })
}
export function updateErpFaReport(id, data) {
  return request({
    url: '/api/demo/erp_fa_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaReport(id) {
  return request({
    url: `/api/demo/erp_fa_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
