import request, { toPageData } from '@/utils/request'

// 科目余额接口：erp_gl_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlBalanceList(params) {
  return request({
    url: '/api/demo/erp_gl_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlBalance(params) {
  return request({
    url: '/api/demo/erp_gl_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_gl_balance/${id}`,
    method: 'get'
  })
}
export function createErpGlBalance(data) {
  return request({
    url: '/api/demo/erp_gl_balance',
    method: 'post',
    data
  })
}
export function updateErpGlBalance(id, data) {
  return request({
    url: '/api/demo/erp_gl_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlBalance(id) {
  return request({
    url: `/api/demo/erp_gl_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
