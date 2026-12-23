import request, { toPageData } from '@/utils/request'

// 质量报表接口：erp_qm_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmReportList(params) {
  return request({
    url: '/api/demo/erp_qm_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmReport(params) {
  return request({
    url: '/api/demo/erp_qm_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmReportDetail(id) {
  return request({
    url: `/api/demo/erp_qm_report/${id}`,
    method: 'get'
  })
}
export function createErpQmReport(data) {
  return request({
    url: '/api/demo/erp_qm_report',
    method: 'post',
    data
  })
}
export function updateErpQmReport(id, data) {
  return request({
    url: '/api/demo/erp_qm_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmReport(id) {
  return request({
    url: `/api/demo/erp_qm_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
