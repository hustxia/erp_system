import request, { toPageData } from '@/utils/request'

// 利润中心余额接口：erp_gl_profit_center_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlProfitCenterBalanceList(params) {
  return request({
    url: '/api/demo/erp_gl_profit_center_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlProfitCenterBalance(params) {
  return request({
    url: '/api/demo/erp_gl_profit_center_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlProfitCenterBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_gl_profit_center_balance/${id}`,
    method: 'get'
  })
}
export function createErpGlProfitCenterBalance(data) {
  return request({
    url: '/api/demo/erp_gl_profit_center_balance',
    method: 'post',
    data
  })
}
export function updateErpGlProfitCenterBalance(id, data) {
  return request({
    url: '/api/demo/erp_gl_profit_center_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlProfitCenterBalance(id) {
  return request({
    url: `/api/demo/erp_gl_profit_center_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
