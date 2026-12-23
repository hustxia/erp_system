import request, { toPageData } from '@/utils/request'

// 客户报价接口：erp_crm_quote（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmQuoteList(params) {
  return request({
    url: '/api/demo/erp_crm_quote/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmQuote(params) {
  return request({
    url: '/api/demo/erp_crm_quote/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmQuoteDetail(id) {
  return request({
    url: `/api/demo/erp_crm_quote/${id}`,
    method: 'get'
  })
}
export function createErpCrmQuote(data) {
  return request({
    url: '/api/demo/erp_crm_quote',
    method: 'post',
    data
  })
}
export function updateErpCrmQuote(id, data) {
  return request({
    url: '/api/demo/erp_crm_quote',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmQuote(id) {
  return request({
    url: `/api/demo/erp_crm_quote/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
