import request, { toPageData } from '@/utils/request'

// 税项明细接口：erp_gl_tax_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlTaxItemList(params) {
  return request({
    url: '/api/demo/erp_gl_tax_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlTaxItem(params) {
  return request({
    url: '/api/demo/erp_gl_tax_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlTaxItemDetail(id) {
  return request({
    url: `/api/demo/erp_gl_tax_item/${id}`,
    method: 'get'
  })
}
export function createErpGlTaxItem(data) {
  return request({
    url: '/api/demo/erp_gl_tax_item',
    method: 'post',
    data
  })
}
export function updateErpGlTaxItem(id, data) {
  return request({
    url: '/api/demo/erp_gl_tax_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlTaxItem(id) {
  return request({
    url: `/api/demo/erp_gl_tax_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
