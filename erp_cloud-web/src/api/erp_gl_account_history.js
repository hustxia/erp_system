import request, { toPageData } from '@/utils/request'

// 科目变更史接口：erp_gl_account_history（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAccountHistoryList(params) {
  return request({
    url: '/api/demo/erp_gl_account_history/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAccountHistory(params) {
  return request({
    url: '/api/demo/erp_gl_account_history/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAccountHistoryDetail(id) {
  return request({
    url: `/api/demo/erp_gl_account_history/${id}`,
    method: 'get'
  })
}
export function createErpGlAccountHistory(data) {
  return request({
    url: '/api/demo/erp_gl_account_history',
    method: 'post',
    data
  })
}
export function updateErpGlAccountHistory(id, data) {
  return request({
    url: '/api/demo/erp_gl_account_history',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAccountHistory(id) {
  return request({
    url: `/api/demo/erp_gl_account_history/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
