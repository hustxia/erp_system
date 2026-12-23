import request, { toPageData } from '@/utils/request'

// 客户报表接口：erp_crm_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmReportList(params) {
  return request({
    url: '/api/demo/erp_crm_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmReport(params) {
  return request({
    url: '/api/demo/erp_crm_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmReportDetail(id) {
  return request({
    url: `/api/demo/erp_crm_report/${id}`,
    method: 'get'
  })
}
export function createErpCrmReport(data) {
  return request({
    url: '/api/demo/erp_crm_report',
    method: 'post',
    data
  })
}
export function updateErpCrmReport(id, data) {
  return request({
    url: '/api/demo/erp_crm_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmReport(id) {
  return request({
    url: `/api/demo/erp_crm_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
