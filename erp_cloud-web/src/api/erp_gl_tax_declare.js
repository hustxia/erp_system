import request, { toPageData } from '@/utils/request'

// 纳税申报接口：erp_gl_tax_declare（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlTaxDeclareList(params) {
  return request({
    url: '/api/demo/erp_gl_tax_declare/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlTaxDeclare(params) {
  return request({
    url: '/api/demo/erp_gl_tax_declare/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlTaxDeclareDetail(id) {
  return request({
    url: `/api/demo/erp_gl_tax_declare/${id}`,
    method: 'get'
  })
}
export function createErpGlTaxDeclare(data) {
  return request({
    url: '/api/demo/erp_gl_tax_declare',
    method: 'post',
    data
  })
}
export function updateErpGlTaxDeclare(id, data) {
  return request({
    url: '/api/demo/erp_gl_tax_declare',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlTaxDeclare(id) {
  return request({
    url: `/api/demo/erp_gl_tax_declare/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
