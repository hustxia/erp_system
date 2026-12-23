import request, { toPageData } from '@/utils/request'

// 供应商信用接口：erp_supplier_credit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierCreditList(params) {
  return request({
    url: '/api/demo/erp_supplier_credit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierCredit(params) {
  return request({
    url: '/api/demo/erp_supplier_credit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierCreditDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_credit/${id}`,
    method: 'get'
  })
}
export function createErpSupplierCredit(data) {
  return request({
    url: '/api/demo/erp_supplier_credit',
    method: 'post',
    data
  })
}
export function updateErpSupplierCredit(id, data) {
  return request({
    url: '/api/demo/erp_supplier_credit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierCredit(id) {
  return request({
    url: `/api/demo/erp_supplier_credit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
