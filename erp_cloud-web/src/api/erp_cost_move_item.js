import request, { toPageData } from '@/utils/request'

// 结转明细接口：erp_cost_move_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostMoveItemList(params) {
  return request({
    url: '/api/demo/erp_cost_move_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostMoveItem(params) {
  return request({
    url: '/api/demo/erp_cost_move_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostMoveItemDetail(id) {
  return request({
    url: `/api/demo/erp_cost_move_item/${id}`,
    method: 'get'
  })
}
export function createErpCostMoveItem(data) {
  return request({
    url: '/api/demo/erp_cost_move_item',
    method: 'post',
    data
  })
}
export function updateErpCostMoveItem(id, data) {
  return request({
    url: '/api/demo/erp_cost_move_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostMoveItem(id) {
  return request({
    url: `/api/demo/erp_cost_move_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
