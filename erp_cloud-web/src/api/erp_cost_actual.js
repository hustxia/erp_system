import request, { toPageData } from '@/utils/request'

// 实际成本接口：erp_cost_actual（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostActualList(params) {
  return request({
    url: '/api/demo/erp_cost_actual/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostActual(params) {
  return request({
    url: '/api/demo/erp_cost_actual/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostActualDetail(id) {
  return request({
    url: `/api/demo/erp_cost_actual/${id}`,
    method: 'get'
  })
}
export function createErpCostActual(data) {
  return request({
    url: '/api/demo/erp_cost_actual',
    method: 'post',
    data
  })
}
export function updateErpCostActual(id, data) {
  return request({
    url: '/api/demo/erp_cost_actual',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostActual(id) {
  return request({
    url: `/api/demo/erp_cost_actual/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
