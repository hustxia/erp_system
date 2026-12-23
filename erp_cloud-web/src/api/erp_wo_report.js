import request, { toPageData } from '@/utils/request'

// 完工报工接口：erp_wo_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReportList(params) {
  return request({
    url: '/api/demo/erp_wo_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoReport(params) {
  return request({
    url: '/api/demo/erp_wo_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReportDetail(id) {
  return request({
    url: `/api/demo/erp_wo_report/${id}`,
    method: 'get'
  })
}
export function createErpWoReport(data) {
  return request({
    url: '/api/demo/erp_wo_report',
    method: 'post',
    data
  })
}
export function updateErpWoReport(id, data) {
  return request({
    url: '/api/demo/erp_wo_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoReport(id) {
  return request({
    url: `/api/demo/erp_wo_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
