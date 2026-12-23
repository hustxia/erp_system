import request, { toPageData } from '@/utils/request'

// 发票明细接口：erp_po_invoice_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoInvoiceItemList(params) {
  return request({
    url: '/api/demo/erp_po_invoice_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoInvoiceItem(params) {
  return request({
    url: '/api/demo/erp_po_invoice_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoInvoiceItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_invoice_item/${id}`,
    method: 'get'
  })
}
export function createErpPoInvoiceItem(data) {
  return request({
    url: '/api/demo/erp_po_invoice_item',
    method: 'post',
    data
  })
}
export function updateErpPoInvoiceItem(id, data) {
  return request({
    url: '/api/demo/erp_po_invoice_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoInvoiceItem(id) {
  return request({
    url: `/api/demo/erp_po_invoice_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
