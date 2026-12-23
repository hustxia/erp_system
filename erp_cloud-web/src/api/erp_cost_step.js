import request, { toPageData } from '@/utils/request'

// 分步成本接口：erp_cost_step（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostStepList(params) {
  return request({
    url: '/api/demo/erp_cost_step/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostStep(params) {
  return request({
    url: '/api/demo/erp_cost_step/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostStepDetail(id) {
  return request({
    url: `/api/demo/erp_cost_step/${id}`,
    method: 'get'
  })
}
export function createErpCostStep(data) {
  return request({
    url: '/api/demo/erp_cost_step',
    method: 'post',
    data
  })
}
export function updateErpCostStep(id, data) {
  return request({
    url: '/api/demo/erp_cost_step',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostStep(id) {
  return request({
    url: `/api/demo/erp_cost_step/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
