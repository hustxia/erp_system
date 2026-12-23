import request, { toPageData } from '@/utils/request'

// 批次成本接口：erp_cost_by_batch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostByBatchList(params) {
  return request({
    url: '/api/demo/erp_cost_by_batch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostByBatch(params) {
  return request({
    url: '/api/demo/erp_cost_by_batch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostByBatchDetail(id) {
  return request({
    url: `/api/demo/erp_cost_by_batch/${id}`,
    method: 'get'
  })
}
export function createErpCostByBatch(data) {
  return request({
    url: '/api/demo/erp_cost_by_batch',
    method: 'post',
    data
  })
}
export function updateErpCostByBatch(id, data) {
  return request({
    url: '/api/demo/erp_cost_by_batch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostByBatch(id) {
  return request({
    url: `/api/demo/erp_cost_by_batch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
