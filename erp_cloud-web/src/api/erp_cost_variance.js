import request, { toPageData } from '@/utils/request'

// 成本差异接口：erp_cost_variance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostVarianceList(params) {
  return request({
    url: '/api/demo/erp_cost_variance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostVariance(params) {
  return request({
    url: '/api/demo/erp_cost_variance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostVarianceDetail(id) {
  return request({
    url: `/api/demo/erp_cost_variance/${id}`,
    method: 'get'
  })
}
export function createErpCostVariance(data) {
  return request({
    url: '/api/demo/erp_cost_variance',
    method: 'post',
    data
  })
}
export function updateErpCostVariance(id, data) {
  return request({
    url: '/api/demo/erp_cost_variance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostVariance(id) {
  return request({
    url: `/api/demo/erp_cost_variance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
