import request, { toPageData } from '@/utils/request'

// 供应商税务信息接口：erp_supplier_tax（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierTaxList(params) {
  return request({
    url: '/api/demo/erp_supplier_tax/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierTax(params) {
  return request({
    url: '/api/demo/erp_supplier_tax/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierTaxDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_tax/${id}`,
    method: 'get'
  })
}
export function createErpSupplierTax(data) {
  return request({
    url: '/api/demo/erp_supplier_tax',
    method: 'post',
    data
  })
}
export function updateErpSupplierTax(id, data) {
  return request({
    url: '/api/demo/erp_supplier_tax',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierTax(id) {
  return request({
    url: `/api/demo/erp_supplier_tax/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
