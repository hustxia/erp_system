import request, { toPageData } from '@/utils/request'

// 成本中心余额接口：erp_gl_cost_center_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCostCenterBalanceList(params) {
  return request({
    url: '/api/demo/erp_gl_cost_center_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCostCenterBalance(params) {
  return request({
    url: '/api/demo/erp_gl_cost_center_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCostCenterBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_gl_cost_center_balance/${id}`,
    method: 'get'
  })
}
export function createErpGlCostCenterBalance(data) {
  return request({
    url: '/api/demo/erp_gl_cost_center_balance',
    method: 'post',
    data
  })
}
export function updateErpGlCostCenterBalance(id, data) {
  return request({
    url: '/api/demo/erp_gl_cost_center_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCostCenterBalance(id) {
  return request({
    url: `/api/demo/erp_gl_cost_center_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
