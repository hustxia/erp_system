import request, { toPageData } from '@/utils/request'

// 现金流量接口：erp_gl_cashflow（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCashflowList(params) {
  return request({
    url: '/api/demo/erp_gl_cashflow/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCashflow(params) {
  return request({
    url: '/api/demo/erp_gl_cashflow/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCashflowDetail(id) {
  return request({
    url: `/api/demo/erp_gl_cashflow/${id}`,
    method: 'get'
  })
}
export function createErpGlCashflow(data) {
  return request({
    url: '/api/demo/erp_gl_cashflow',
    method: 'post',
    data
  })
}
export function updateErpGlCashflow(id, data) {
  return request({
    url: '/api/demo/erp_gl_cashflow',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCashflow(id) {
  return request({
    url: `/api/demo/erp_gl_cashflow/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
