import request, { toPageData } from '@/utils/request'

// 采购价历史接口：erp_po_price_history（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoPriceHistoryList(params) {
  return request({
    url: '/api/demo/erp_po_price_history/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoPriceHistory(params) {
  return request({
    url: '/api/demo/erp_po_price_history/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoPriceHistoryDetail(id) {
  return request({
    url: `/api/demo/erp_po_price_history/${id}`,
    method: 'get'
  })
}
export function createErpPoPriceHistory(data) {
  return request({
    url: '/api/demo/erp_po_price_history',
    method: 'post',
    data
  })
}
export function updateErpPoPriceHistory(id, data) {
  return request({
    url: '/api/demo/erp_po_price_history',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoPriceHistory(id) {
  return request({
    url: `/api/demo/erp_po_price_history/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
