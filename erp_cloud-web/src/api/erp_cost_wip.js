import request, { toPageData } from '@/utils/request'

// 在制品成本接口：erp_cost_wip（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostWipList(params) {
  return request({
    url: '/api/demo/erp_cost_wip/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostWip(params) {
  return request({
    url: '/api/demo/erp_cost_wip/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostWipDetail(id) {
  return request({
    url: `/api/demo/erp_cost_wip/${id}`,
    method: 'get'
  })
}
export function createErpCostWip(data) {
  return request({
    url: '/api/demo/erp_cost_wip',
    method: 'post',
    data
  })
}
export function updateErpCostWip(id, data) {
  return request({
    url: '/api/demo/erp_cost_wip',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostWip(id) {
  return request({
    url: `/api/demo/erp_cost_wip/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
