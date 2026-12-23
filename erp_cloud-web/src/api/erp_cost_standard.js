import request, { toPageData } from '@/utils/request'

// 标准成本接口：erp_cost_standard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostStandardList(params) {
  return request({
    url: '/api/demo/erp_cost_standard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostStandard(params) {
  return request({
    url: '/api/demo/erp_cost_standard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostStandardDetail(id) {
  return request({
    url: `/api/demo/erp_cost_standard/${id}`,
    method: 'get'
  })
}
export function createErpCostStandard(data) {
  return request({
    url: '/api/demo/erp_cost_standard',
    method: 'post',
    data
  })
}
export function updateErpCostStandard(id, data) {
  return request({
    url: '/api/demo/erp_cost_standard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostStandard(id) {
  return request({
    url: `/api/demo/erp_cost_standard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
