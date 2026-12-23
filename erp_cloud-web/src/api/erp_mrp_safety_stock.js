import request, { toPageData } from '@/utils/request'

// 计划安全库存接口：erp_mrp_safety_stock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpSafetyStockList(params) {
  return request({
    url: '/api/demo/erp_mrp_safety_stock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpSafetyStock(params) {
  return request({
    url: '/api/demo/erp_mrp_safety_stock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpSafetyStockDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_safety_stock/${id}`,
    method: 'get'
  })
}
export function createErpMrpSafetyStock(data) {
  return request({
    url: '/api/demo/erp_mrp_safety_stock',
    method: 'post',
    data
  })
}
export function updateErpMrpSafetyStock(id, data) {
  return request({
    url: '/api/demo/erp_mrp_safety_stock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpSafetyStock(id) {
  return request({
    url: `/api/demo/erp_mrp_safety_stock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
