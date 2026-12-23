import request, { toPageData } from '@/utils/request'

// 成本报表接口：erp_cost_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostReportList(params) {
  return request({
    url: '/api/demo/erp_cost_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostReport(params) {
  return request({
    url: '/api/demo/erp_cost_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostReportDetail(id) {
  return request({
    url: `/api/demo/erp_cost_report/${id}`,
    method: 'get'
  })
}
export function createErpCostReport(data) {
  return request({
    url: '/api/demo/erp_cost_report',
    method: 'post',
    data
  })
}
export function updateErpCostReport(id, data) {
  return request({
    url: '/api/demo/erp_cost_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostReport(id) {
  return request({
    url: `/api/demo/erp_cost_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
