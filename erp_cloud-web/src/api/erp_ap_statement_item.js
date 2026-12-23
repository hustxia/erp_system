import request, { toPageData } from '@/utils/request'

// 对账明细接口：erp_ap_statement_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApStatementItemList(params) {
  return request({
    url: '/api/demo/erp_ap_statement_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApStatementItem(params) {
  return request({
    url: '/api/demo/erp_ap_statement_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApStatementItemDetail(id) {
  return request({
    url: `/api/demo/erp_ap_statement_item/${id}`,
    method: 'get'
  })
}
export function createErpApStatementItem(data) {
  return request({
    url: '/api/demo/erp_ap_statement_item',
    method: 'post',
    data
  })
}
export function updateErpApStatementItem(id, data) {
  return request({
    url: '/api/demo/erp_ap_statement_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApStatementItem(id) {
  return request({
    url: `/api/demo/erp_ap_statement_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
