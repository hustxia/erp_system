import request, { toPageData } from '@/utils/request'

// 库存冻结明细接口：erp_inv_stock_freeze（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvStockFreezeList(params) {
  return request({
    url: '/api/demo/erp_inv_stock_freeze/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvStockFreeze(params) {
  return request({
    url: '/api/demo/erp_inv_stock_freeze/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvStockFreezeDetail(id) {
  return request({
    url: `/api/demo/erp_inv_stock_freeze/${id}`,
    method: 'get'
  })
}
export function createErpInvStockFreeze(data) {
  return request({
    url: '/api/demo/erp_inv_stock_freeze',
    method: 'post',
    data
  })
}
export function updateErpInvStockFreeze(id, data) {
  return request({
    url: '/api/demo/erp_inv_stock_freeze',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvStockFreeze(id) {
  return request({
    url: `/api/demo/erp_inv_stock_freeze/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
