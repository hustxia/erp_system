import request, { toPageData } from '@/utils/request'

// 采购税金接口：erp_po_tax（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoTaxList(params) {
  return request({
    url: '/api/demo/erp_po_tax/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoTax(params) {
  return request({
    url: '/api/demo/erp_po_tax/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoTaxDetail(id) {
  return request({
    url: `/api/demo/erp_po_tax/${id}`,
    method: 'get'
  })
}
export function createErpPoTax(data) {
  return request({
    url: '/api/demo/erp_po_tax',
    method: 'post',
    data
  })
}
export function updateErpPoTax(id, data) {
  return request({
    url: '/api/demo/erp_po_tax',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoTax(id) {
  return request({
    url: `/api/demo/erp_po_tax/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
