import request, { toPageData } from '@/utils/request'

// 制造费用接口：erp_cost_overhead（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostOverheadList(params) {
  return request({
    url: '/api/demo/erp_cost_overhead/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostOverhead(params) {
  return request({
    url: '/api/demo/erp_cost_overhead/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostOverheadDetail(id) {
  return request({
    url: `/api/demo/erp_cost_overhead/${id}`,
    method: 'get'
  })
}
export function createErpCostOverhead(data) {
  return request({
    url: '/api/demo/erp_cost_overhead',
    method: 'post',
    data
  })
}
export function updateErpCostOverhead(id, data) {
  return request({
    url: '/api/demo/erp_cost_overhead',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostOverhead(id) {
  return request({
    url: `/api/demo/erp_cost_overhead/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
