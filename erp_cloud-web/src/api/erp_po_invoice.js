import request, { toPageData } from '@/utils/request'

// 采购发票接口：erp_po_invoice（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoInvoiceList(params) {
  return request({
    url: '/api/demo/erp_po_invoice/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoInvoice(params) {
  return request({
    url: '/api/demo/erp_po_invoice/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoInvoiceDetail(id) {
  return request({
    url: `/api/demo/erp_po_invoice/${id}`,
    method: 'get'
  })
}
export function createErpPoInvoice(data) {
  return request({
    url: '/api/demo/erp_po_invoice',
    method: 'post',
    data
  })
}
export function updateErpPoInvoice(id, data) {
  return request({
    url: '/api/demo/erp_po_invoice',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoInvoice(id) {
  return request({
    url: `/api/demo/erp_po_invoice/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
