import request, { toPageData } from '@/utils/request'

// 应收发票接口：erp_ar_invoice（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArInvoiceList(params) {
  return request({
    url: '/api/demo/erp_ar_invoice/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArInvoice(params) {
  return request({
    url: '/api/demo/erp_ar_invoice/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArInvoiceDetail(id) {
  return request({
    url: `/api/demo/erp_ar_invoice/${id}`,
    method: 'get'
  })
}
export function createErpArInvoice(data) {
  return request({
    url: '/api/demo/erp_ar_invoice',
    method: 'post',
    data
  })
}
export function updateErpArInvoice(id, data) {
  return request({
    url: '/api/demo/erp_ar_invoice',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArInvoice(id) {
  return request({
    url: `/api/demo/erp_ar_invoice/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
