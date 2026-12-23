import request, { toPageData } from '@/utils/request'

// 质量成本接口：erp_qm_cost（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmCostList(params) {
  return request({
    url: '/api/demo/erp_qm_cost/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmCost(params) {
  return request({
    url: '/api/demo/erp_qm_cost/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmCostDetail(id) {
  return request({
    url: `/api/demo/erp_qm_cost/${id}`,
    method: 'get'
  })
}
export function createErpQmCost(data) {
  return request({
    url: '/api/demo/erp_qm_cost',
    method: 'post',
    data
  })
}
export function updateErpQmCost(id, data) {
  return request({
    url: '/api/demo/erp_qm_cost',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmCost(id) {
  return request({
    url: `/api/demo/erp_qm_cost/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
