import request, { toPageData } from '@/utils/request'

// 发票登记接口：erp_gl_invoice_register（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlInvoiceRegisterList(params) {
  return request({
    url: '/api/demo/erp_gl_invoice_register/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlInvoiceRegister(params) {
  return request({
    url: '/api/demo/erp_gl_invoice_register/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlInvoiceRegisterDetail(id) {
  return request({
    url: `/api/demo/erp_gl_invoice_register/${id}`,
    method: 'get'
  })
}
export function createErpGlInvoiceRegister(data) {
  return request({
    url: '/api/demo/erp_gl_invoice_register',
    method: 'post',
    data
  })
}
export function updateErpGlInvoiceRegister(id, data) {
  return request({
    url: '/api/demo/erp_gl_invoice_register',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlInvoiceRegister(id) {
  return request({
    url: `/api/demo/erp_gl_invoice_register/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
