import request, { toPageData } from '@/utils/request'

// 试算平衡接口：erp_gl_trial_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlTrialBalanceList(params) {
  return request({
    url: '/api/demo/erp_gl_trial_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlTrialBalance(params) {
  return request({
    url: '/api/demo/erp_gl_trial_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlTrialBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_gl_trial_balance/${id}`,
    method: 'get'
  })
}
export function createErpGlTrialBalance(data) {
  return request({
    url: '/api/demo/erp_gl_trial_balance',
    method: 'post',
    data
  })
}
export function updateErpGlTrialBalance(id, data) {
  return request({
    url: '/api/demo/erp_gl_trial_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlTrialBalance(id) {
  return request({
    url: `/api/demo/erp_gl_trial_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
