import request, { toPageData } from '@/utils/request'

// 物料税务属性接口：erp_item_tax（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemTaxList(params) {
  return request({
    url: '/api/demo/erp_item_tax/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemTax(params) {
  return request({
    url: '/api/demo/erp_item_tax/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemTaxDetail(id) {
  return request({
    url: `/api/demo/erp_item_tax/${id}`,
    method: 'get'
  })
}
export function createErpItemTax(data) {
  return request({
    url: '/api/demo/erp_item_tax',
    method: 'post',
    data
  })
}
export function updateErpItemTax(id, data) {
  return request({
    url: '/api/demo/erp_item_tax',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemTax(id) {
  return request({
    url: `/api/demo/erp_item_tax/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
