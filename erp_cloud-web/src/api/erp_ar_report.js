import request, { toPageData } from '@/utils/request'

// 应收报表接口：erp_ar_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArReportList(params) {
  return request({
    url: '/api/demo/erp_ar_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArReport(params) {
  return request({
    url: '/api/demo/erp_ar_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArReportDetail(id) {
  return request({
    url: `/api/demo/erp_ar_report/${id}`,
    method: 'get'
  })
}
export function createErpArReport(data) {
  return request({
    url: '/api/demo/erp_ar_report',
    method: 'post',
    data
  })
}
export function updateErpArReport(id, data) {
  return request({
    url: '/api/demo/erp_ar_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArReport(id) {
  return request({
    url: `/api/demo/erp_ar_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
