import request, { toPageData } from '@/utils/request'

// 差异分析接口：erp_cost_variance_analysis（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostVarianceAnalysisList(params) {
  return request({
    url: '/api/demo/erp_cost_variance_analysis/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostVarianceAnalysis(params) {
  return request({
    url: '/api/demo/erp_cost_variance_analysis/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostVarianceAnalysisDetail(id) {
  return request({
    url: `/api/demo/erp_cost_variance_analysis/${id}`,
    method: 'get'
  })
}
export function createErpCostVarianceAnalysis(data) {
  return request({
    url: '/api/demo/erp_cost_variance_analysis',
    method: 'post',
    data
  })
}
export function updateErpCostVarianceAnalysis(id, data) {
  return request({
    url: '/api/demo/erp_cost_variance_analysis',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostVarianceAnalysis(id) {
  return request({
    url: `/api/demo/erp_cost_variance_analysis/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
