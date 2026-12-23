import request, { toPageData } from '@/utils/request'

// 库存成本接口：erp_inv_cost（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvCostList(params) {
  return request({
    url: '/api/demo/erp_inv_cost/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvCost(params) {
  return request({
    url: '/api/demo/erp_inv_cost/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvCostDetail(id) {
  return request({
    url: `/api/demo/erp_inv_cost/${id}`,
    method: 'get'
  })
}
export function createErpInvCost(data) {
  return request({
    url: '/api/demo/erp_inv_cost',
    method: 'post',
    data
  })
}
export function updateErpInvCost(id, data) {
  return request({
    url: '/api/demo/erp_inv_cost',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvCost(id) {
  return request({
    url: `/api/demo/erp_inv_cost/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
