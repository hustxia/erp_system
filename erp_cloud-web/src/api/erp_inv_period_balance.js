import request, { toPageData } from '@/utils/request'

// 期初期末接口：erp_inv_period_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvPeriodBalanceList(params) {
  return request({
    url: '/api/demo/erp_inv_period_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvPeriodBalance(params) {
  return request({
    url: '/api/demo/erp_inv_period_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvPeriodBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_inv_period_balance/${id}`,
    method: 'get'
  })
}
export function createErpInvPeriodBalance(data) {
  return request({
    url: '/api/demo/erp_inv_period_balance',
    method: 'post',
    data
  })
}
export function updateErpInvPeriodBalance(id, data) {
  return request({
    url: '/api/demo/erp_inv_period_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvPeriodBalance(id) {
  return request({
    url: `/api/demo/erp_inv_period_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
