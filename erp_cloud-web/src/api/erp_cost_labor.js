import request, { toPageData } from '@/utils/request'

// 人工成本接口：erp_cost_labor（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostLaborList(params) {
  return request({
    url: '/api/demo/erp_cost_labor/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostLabor(params) {
  return request({
    url: '/api/demo/erp_cost_labor/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostLaborDetail(id) {
  return request({
    url: `/api/demo/erp_cost_labor/${id}`,
    method: 'get'
  })
}
export function createErpCostLabor(data) {
  return request({
    url: '/api/demo/erp_cost_labor',
    method: 'post',
    data
  })
}
export function updateErpCostLabor(id, data) {
  return request({
    url: '/api/demo/erp_cost_labor',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostLabor(id) {
  return request({
    url: `/api/demo/erp_cost_labor/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
