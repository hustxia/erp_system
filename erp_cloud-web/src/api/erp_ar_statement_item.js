import request, { toPageData } from '@/utils/request'

// 对账明细接口：erp_ar_statement_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArStatementItemList(params) {
  return request({
    url: '/api/demo/erp_ar_statement_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArStatementItem(params) {
  return request({
    url: '/api/demo/erp_ar_statement_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArStatementItemDetail(id) {
  return request({
    url: `/api/demo/erp_ar_statement_item/${id}`,
    method: 'get'
  })
}
export function createErpArStatementItem(data) {
  return request({
    url: '/api/demo/erp_ar_statement_item',
    method: 'post',
    data
  })
}
export function updateErpArStatementItem(id, data) {
  return request({
    url: '/api/demo/erp_ar_statement_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArStatementItem(id) {
  return request({
    url: `/api/demo/erp_ar_statement_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
