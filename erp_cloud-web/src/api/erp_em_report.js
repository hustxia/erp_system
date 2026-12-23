import request, { toPageData } from '@/utils/request'

// 设备报表接口：erp_em_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmReportList(params) {
  return request({
    url: '/api/demo/erp_em_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmReport(params) {
  return request({
    url: '/api/demo/erp_em_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmReportDetail(id) {
  return request({
    url: `/api/demo/erp_em_report/${id}`,
    method: 'get'
  })
}
export function createErpEmReport(data) {
  return request({
    url: '/api/demo/erp_em_report',
    method: 'post',
    data
  })
}
export function updateErpEmReport(id, data) {
  return request({
    url: '/api/demo/erp_em_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmReport(id) {
  return request({
    url: `/api/demo/erp_em_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
