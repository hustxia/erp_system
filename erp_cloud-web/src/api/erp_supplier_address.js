import request, { toPageData } from '@/utils/request'

// 供应商地址接口：erp_supplier_address（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierAddressList(params) {
  return request({
    url: '/api/demo/erp_supplier_address/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierAddress(params) {
  return request({
    url: '/api/demo/erp_supplier_address/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierAddressDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_address/${id}`,
    method: 'get'
  })
}
export function createErpSupplierAddress(data) {
  return request({
    url: '/api/demo/erp_supplier_address',
    method: 'post',
    data
  })
}
export function updateErpSupplierAddress(id, data) {
  return request({
    url: '/api/demo/erp_supplier_address',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierAddress(id) {
  return request({
    url: `/api/demo/erp_supplier_address/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
