import request, { toPageData } from '@/utils/request'

// 供应商品牌接口：erp_supplier_brand（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierBrandList(params) {
  return request({
    url: '/api/demo/erp_supplier_brand/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierBrand(params) {
  return request({
    url: '/api/demo/erp_supplier_brand/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierBrandDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_brand/${id}`,
    method: 'get'
  })
}
export function createErpSupplierBrand(data) {
  return request({
    url: '/api/demo/erp_supplier_brand',
    method: 'post',
    data
  })
}
export function updateErpSupplierBrand(id, data) {
  return request({
    url: '/api/demo/erp_supplier_brand',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierBrand(id) {
  return request({
    url: `/api/demo/erp_supplier_brand/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
