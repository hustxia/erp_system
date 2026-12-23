import request, { toPageData } from '@/utils/request'

// 库存明细接口：erp_inv_stock_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvStockItemList(params) {
  return request({
    url: '/api/demo/erp_inv_stock_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvStockItem(params) {
  return request({
    url: '/api/demo/erp_inv_stock_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvStockItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_stock_item/${id}`,
    method: 'get'
  })
}
export function createErpInvStockItem(data) {
  return request({
    url: '/api/demo/erp_inv_stock_item',
    method: 'post',
    data
  })
}
export function updateErpInvStockItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_stock_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvStockItem(id) {
  return request({
    url: `/api/demo/erp_inv_stock_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
