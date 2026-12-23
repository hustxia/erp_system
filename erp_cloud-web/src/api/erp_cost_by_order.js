import request, { toPageData } from '@/utils/request'

// 订单成本接口：erp_cost_by_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostByOrderList(params) {
  return request({
    url: '/api/demo/erp_cost_by_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostByOrder(params) {
  return request({
    url: '/api/demo/erp_cost_by_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostByOrderDetail(id) {
  return request({
    url: `/api/demo/erp_cost_by_order/${id}`,
    method: 'get'
  })
}
export function createErpCostByOrder(data) {
  return request({
    url: '/api/demo/erp_cost_by_order',
    method: 'post',
    data
  })
}
export function updateErpCostByOrder(id, data) {
  return request({
    url: '/api/demo/erp_cost_by_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostByOrder(id) {
  return request({
    url: `/api/demo/erp_cost_by_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
