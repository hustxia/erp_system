import request, { toPageData } from '@/utils/request'

// 报工明细接口：erp_wo_report_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReportItemList(params) {
  return request({
    url: '/api/demo/erp_wo_report_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoReportItem(params) {
  return request({
    url: '/api/demo/erp_wo_report_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReportItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_report_item/${id}`,
    method: 'get'
  })
}
export function createErpWoReportItem(data) {
  return request({
    url: '/api/demo/erp_wo_report_item',
    method: 'post',
    data
  })
}
export function updateErpWoReportItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_report_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoReportItem(id) {
  return request({
    url: `/api/demo/erp_wo_report_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
