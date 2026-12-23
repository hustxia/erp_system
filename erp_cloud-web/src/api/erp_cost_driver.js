import request, { toPageData } from '@/utils/request'

// 成本动因接口：erp_cost_driver（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostDriverList(params) {
  return request({
    url: '/api/demo/erp_cost_driver/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostDriver(params) {
  return request({
    url: '/api/demo/erp_cost_driver/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostDriverDetail(id) {
  return request({
    url: `/api/demo/erp_cost_driver/${id}`,
    method: 'get'
  })
}
export function createErpCostDriver(data) {
  return request({
    url: '/api/demo/erp_cost_driver',
    method: 'post',
    data
  })
}
export function updateErpCostDriver(id, data) {
  return request({
    url: '/api/demo/erp_cost_driver',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostDriver(id) {
  return request({
    url: `/api/demo/erp_cost_driver/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
