import request, { toPageData } from '@/utils/request'

// 汇报明细接口：erp_oa_report_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaReportItemList(params) {
  return request({
    url: '/api/demo/erp_oa_report_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaReportItem(params) {
  return request({
    url: '/api/demo/erp_oa_report_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaReportItemDetail(id) {
  return request({
    url: `/api/demo/erp_oa_report_item/${id}`,
    method: 'get'
  })
}
export function createErpOaReportItem(data) {
  return request({
    url: '/api/demo/erp_oa_report_item',
    method: 'post',
    data
  })
}
export function updateErpOaReportItem(id, data) {
  return request({
    url: '/api/demo/erp_oa_report_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaReportItem(id) {
  return request({
    url: `/api/demo/erp_oa_report_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
