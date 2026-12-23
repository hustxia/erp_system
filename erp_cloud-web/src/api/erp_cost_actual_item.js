import request, { toPageData } from '@/utils/request'

// 实际成本明细接口：erp_cost_actual_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostActualItemList(params) {
  return request({
    url: '/api/demo/erp_cost_actual_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostActualItem(params) {
  return request({
    url: '/api/demo/erp_cost_actual_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostActualItemDetail(id) {
  return request({
    url: `/api/demo/erp_cost_actual_item/${id}`,
    method: 'get'
  })
}
export function createErpCostActualItem(data) {
  return request({
    url: '/api/demo/erp_cost_actual_item',
    method: 'post',
    data
  })
}
export function updateErpCostActualItem(id, data) {
  return request({
    url: '/api/demo/erp_cost_actual_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostActualItem(id) {
  return request({
    url: `/api/demo/erp_cost_actual_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
