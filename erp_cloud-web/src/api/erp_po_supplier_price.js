import request, { toPageData } from '@/utils/request'

// 供应商采购价接口：erp_po_supplier_price（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoSupplierPriceList(params) {
  return request({
    url: '/api/demo/erp_po_supplier_price/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoSupplierPrice(params) {
  return request({
    url: '/api/demo/erp_po_supplier_price/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoSupplierPriceDetail(id) {
  return request({
    url: `/api/demo/erp_po_supplier_price/${id}`,
    method: 'get'
  })
}
export function createErpPoSupplierPrice(data) {
  return request({
    url: '/api/demo/erp_po_supplier_price',
    method: 'post',
    data
  })
}
export function updateErpPoSupplierPrice(id, data) {
  return request({
    url: '/api/demo/erp_po_supplier_price',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoSupplierPrice(id) {
  return request({
    url: `/api/demo/erp_po_supplier_price/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
