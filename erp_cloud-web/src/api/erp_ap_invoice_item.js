import request, { toPageData } from '@/utils/request'

// 应付发票明细接口：erp_ap_invoice_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApInvoiceItemList(params) {
  return request({
    url: '/api/demo/erp_ap_invoice_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApInvoiceItem(params) {
  return request({
    url: '/api/demo/erp_ap_invoice_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApInvoiceItemDetail(id) {
  return request({
    url: `/api/demo/erp_ap_invoice_item/${id}`,
    method: 'get'
  })
}
export function createErpApInvoiceItem(data) {
  return request({
    url: '/api/demo/erp_ap_invoice_item',
    method: 'post',
    data
  })
}
export function updateErpApInvoiceItem(id, data) {
  return request({
    url: '/api/demo/erp_ap_invoice_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApInvoiceItem(id) {
  return request({
    url: `/api/demo/erp_ap_invoice_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
