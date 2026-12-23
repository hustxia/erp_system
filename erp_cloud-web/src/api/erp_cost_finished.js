import request, { toPageData } from '@/utils/request'

// 完工成本接口：erp_cost_finished（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostFinishedList(params) {
  return request({
    url: '/api/demo/erp_cost_finished/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostFinished(params) {
  return request({
    url: '/api/demo/erp_cost_finished/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostFinishedDetail(id) {
  return request({
    url: `/api/demo/erp_cost_finished/${id}`,
    method: 'get'
  })
}
export function createErpCostFinished(data) {
  return request({
    url: '/api/demo/erp_cost_finished',
    method: 'post',
    data
  })
}
export function updateErpCostFinished(id, data) {
  return request({
    url: '/api/demo/erp_cost_finished',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostFinished(id) {
  return request({
    url: `/api/demo/erp_cost_finished/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
