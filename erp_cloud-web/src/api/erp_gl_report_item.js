import request, { toPageData } from '@/utils/request'

// 报表项目接口：erp_gl_report_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlReportItemList(params) {
  return request({
    url: '/api/demo/erp_gl_report_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlReportItem(params) {
  return request({
    url: '/api/demo/erp_gl_report_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlReportItemDetail(id) {
  return request({
    url: `/api/demo/erp_gl_report_item/${id}`,
    method: 'get'
  })
}
export function createErpGlReportItem(data) {
  return request({
    url: '/api/demo/erp_gl_report_item',
    method: 'post',
    data
  })
}
export function updateErpGlReportItem(id, data) {
  return request({
    url: '/api/demo/erp_gl_report_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlReportItem(id) {
  return request({
    url: `/api/demo/erp_gl_report_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
