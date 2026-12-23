import request, { toPageData } from '@/utils/request'

// 销售发票接口：erp_so_invoice（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoInvoiceList(params) {
  return request({
    url: '/api/demo/erp_so_invoice/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoInvoice(params) {
  return request({
    url: '/api/demo/erp_so_invoice/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoInvoiceDetail(id) {
  return request({
    url: `/api/demo/erp_so_invoice/${id}`,
    method: 'get'
  })
}
export function createErpSoInvoice(data) {
  return request({
    url: '/api/demo/erp_so_invoice',
    method: 'post',
    data
  })
}
export function updateErpSoInvoice(id, data) {
  return request({
    url: '/api/demo/erp_so_invoice',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoInvoice(id) {
  return request({
    url: `/api/demo/erp_so_invoice/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
