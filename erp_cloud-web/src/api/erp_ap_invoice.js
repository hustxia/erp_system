import request, { toPageData } from '@/utils/request'

// 应付发票接口：erp_ap_invoice（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApInvoiceList(params) {
  return request({
    url: '/api/demo/erp_ap_invoice/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApInvoice(params) {
  return request({
    url: '/api/demo/erp_ap_invoice/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApInvoiceDetail(id) {
  return request({
    url: `/api/demo/erp_ap_invoice/${id}`,
    method: 'get'
  })
}
export function createErpApInvoice(data) {
  return request({
    url: '/api/demo/erp_ap_invoice',
    method: 'post',
    data
  })
}
export function updateErpApInvoice(id, data) {
  return request({
    url: '/api/demo/erp_ap_invoice',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApInvoice(id) {
  return request({
    url: `/api/demo/erp_ap_invoice/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
