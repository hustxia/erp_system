import request, { toPageData } from '@/utils/request'

// 成本调整接口：erp_cost_adjust（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostAdjustList(params) {
  return request({
    url: '/api/demo/erp_cost_adjust/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostAdjust(params) {
  return request({
    url: '/api/demo/erp_cost_adjust/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostAdjustDetail(id) {
  return request({
    url: `/api/demo/erp_cost_adjust/${id}`,
    method: 'get'
  })
}
export function createErpCostAdjust(data) {
  return request({
    url: '/api/demo/erp_cost_adjust',
    method: 'post',
    data
  })
}
export function updateErpCostAdjust(id, data) {
  return request({
    url: '/api/demo/erp_cost_adjust',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostAdjust(id) {
  return request({
    url: `/api/demo/erp_cost_adjust/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
