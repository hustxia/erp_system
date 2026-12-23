import request, { toPageData } from '@/utils/request'

// 成本结转接口：erp_cost_move（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostMoveList(params) {
  return request({
    url: '/api/demo/erp_cost_move/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostMove(params) {
  return request({
    url: '/api/demo/erp_cost_move/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostMoveDetail(id) {
  return request({
    url: `/api/demo/erp_cost_move/${id}`,
    method: 'get'
  })
}
export function createErpCostMove(data) {
  return request({
    url: '/api/demo/erp_cost_move',
    method: 'post',
    data
  })
}
export function updateErpCostMove(id, data) {
  return request({
    url: '/api/demo/erp_cost_move',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostMove(id) {
  return request({
    url: `/api/demo/erp_cost_move/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
