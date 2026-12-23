import request, { toPageData } from '@/utils/request'

// 仓储报表接口：erp_wms_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsReportList(params) {
  return request({
    url: '/api/demo/erp_wms_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsReport(params) {
  return request({
    url: '/api/demo/erp_wms_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsReportDetail(id) {
  return request({
    url: `/api/demo/erp_wms_report/${id}`,
    method: 'get'
  })
}
export function createErpWmsReport(data) {
  return request({
    url: '/api/demo/erp_wms_report',
    method: 'post',
    data
  })
}
export function updateErpWmsReport(id, data) {
  return request({
    url: '/api/demo/erp_wms_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsReport(id) {
  return request({
    url: `/api/demo/erp_wms_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
