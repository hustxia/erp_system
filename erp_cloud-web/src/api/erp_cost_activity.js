import request, { toPageData } from '@/utils/request'

// 作业成本接口：erp_cost_activity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostActivityList(params) {
  return request({
    url: '/api/demo/erp_cost_activity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostActivity(params) {
  return request({
    url: '/api/demo/erp_cost_activity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostActivityDetail(id) {
  return request({
    url: `/api/demo/erp_cost_activity/${id}`,
    method: 'get'
  })
}
export function createErpCostActivity(data) {
  return request({
    url: '/api/demo/erp_cost_activity',
    method: 'post',
    data
  })
}
export function updateErpCostActivity(id, data) {
  return request({
    url: '/api/demo/erp_cost_activity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostActivity(id) {
  return request({
    url: `/api/demo/erp_cost_activity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
