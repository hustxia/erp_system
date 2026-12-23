import request, { toPageData } from '@/utils/request'

// 工作汇报接口：erp_oa_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaReportList(params) {
  return request({
    url: '/api/demo/erp_oa_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaReport(params) {
  return request({
    url: '/api/demo/erp_oa_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaReportDetail(id) {
  return request({
    url: `/api/demo/erp_oa_report/${id}`,
    method: 'get'
  })
}
export function createErpOaReport(data) {
  return request({
    url: '/api/demo/erp_oa_report',
    method: 'post',
    data
  })
}
export function updateErpOaReport(id, data) {
  return request({
    url: '/api/demo/erp_oa_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaReport(id) {
  return request({
    url: `/api/demo/erp_oa_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
