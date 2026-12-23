import request, { toPageData } from '@/utils/request'

// BOM成本接口：erp_bom_cost（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomCostList(params) {
  return request({
    url: '/api/demo/erp_bom_cost/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomCost(params) {
  return request({
    url: '/api/demo/erp_bom_cost/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomCostDetail(id) {
  return request({
    url: `/api/demo/erp_bom_cost/${id}`,
    method: 'get'
  })
}
export function createErpBomCost(data) {
  return request({
    url: '/api/demo/erp_bom_cost',
    method: 'post',
    data
  })
}
export function updateErpBomCost(id, data) {
  return request({
    url: '/api/demo/erp_bom_cost',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomCost(id) {
  return request({
    url: `/api/demo/erp_bom_cost/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
