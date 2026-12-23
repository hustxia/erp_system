import request, { toPageData } from '@/utils/request'

// 库存报表接口：erp_inv_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReportList(params) {
  return request({
    url: '/api/demo/erp_inv_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReport(params) {
  return request({
    url: '/api/demo/erp_inv_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReportDetail(id) {
  return request({
    url: `/api/demo/erp_inv_report/${id}`,
    method: 'get'
  })
}
export function createErpInvReport(data) {
  return request({
    url: '/api/demo/erp_inv_report',
    method: 'post',
    data
  })
}
export function updateErpInvReport(id, data) {
  return request({
    url: '/api/demo/erp_inv_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReport(id) {
  return request({
    url: `/api/demo/erp_inv_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
