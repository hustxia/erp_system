import request, { toPageData } from '@/utils/request'

// 成本归集接口：erp_cost_center_alloc（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostCenterAllocList(params) {
  return request({
    url: '/api/demo/erp_cost_center_alloc/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostCenterAlloc(params) {
  return request({
    url: '/api/demo/erp_cost_center_alloc/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostCenterAllocDetail(id) {
  return request({
    url: `/api/demo/erp_cost_center_alloc/${id}`,
    method: 'get'
  })
}
export function createErpCostCenterAlloc(data) {
  return request({
    url: '/api/demo/erp_cost_center_alloc',
    method: 'post',
    data
  })
}
export function updateErpCostCenterAlloc(id, data) {
  return request({
    url: '/api/demo/erp_cost_center_alloc',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostCenterAlloc(id) {
  return request({
    url: `/api/demo/erp_cost_center_alloc/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
