import request, { toPageData } from '@/utils/request'

// 成本中心统计接口：erp_cost_center_stat（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostCenterStatList(params) {
  return request({
    url: '/api/demo/erp_cost_center_stat/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostCenterStat(params) {
  return request({
    url: '/api/demo/erp_cost_center_stat/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostCenterStatDetail(id) {
  return request({
    url: `/api/demo/erp_cost_center_stat/${id}`,
    method: 'get'
  })
}
export function createErpCostCenterStat(data) {
  return request({
    url: '/api/demo/erp_cost_center_stat',
    method: 'post',
    data
  })
}
export function updateErpCostCenterStat(id, data) {
  return request({
    url: '/api/demo/erp_cost_center_stat',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostCenterStat(id) {
  return request({
    url: `/api/demo/erp_cost_center_stat/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
