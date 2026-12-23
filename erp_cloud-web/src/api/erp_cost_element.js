import request, { toPageData } from '@/utils/request'

// 成本要素接口：erp_cost_element（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostElementList(params) {
  return request({
    url: '/api/demo/erp_cost_element/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostElement(params) {
  return request({
    url: '/api/demo/erp_cost_element/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostElementDetail(id) {
  return request({
    url: `/api/demo/erp_cost_element/${id}`,
    method: 'get'
  })
}
export function createErpCostElement(data) {
  return request({
    url: '/api/demo/erp_cost_element',
    method: 'post',
    data
  })
}
export function updateErpCostElement(id, data) {
  return request({
    url: '/api/demo/erp_cost_element',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostElement(id) {
  return request({
    url: `/api/demo/erp_cost_element/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
