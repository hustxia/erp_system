import request, { toPageData } from '@/utils/request'

// 费用分配接口：erp_cost_allocation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostAllocationList(params) {
  return request({
    url: '/api/demo/erp_cost_allocation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostAllocation(params) {
  return request({
    url: '/api/demo/erp_cost_allocation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostAllocationDetail(id) {
  return request({
    url: `/api/demo/erp_cost_allocation/${id}`,
    method: 'get'
  })
}
export function createErpCostAllocation(data) {
  return request({
    url: '/api/demo/erp_cost_allocation',
    method: 'post',
    data
  })
}
export function updateErpCostAllocation(id, data) {
  return request({
    url: '/api/demo/erp_cost_allocation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostAllocation(id) {
  return request({
    url: `/api/demo/erp_cost_allocation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
