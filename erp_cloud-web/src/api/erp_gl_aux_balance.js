import request, { toPageData } from '@/utils/request'

// 辅助核算余额接口：erp_gl_aux_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAuxBalanceList(params) {
  return request({
    url: '/api/demo/erp_gl_aux_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAuxBalance(params) {
  return request({
    url: '/api/demo/erp_gl_aux_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAuxBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_gl_aux_balance/${id}`,
    method: 'get'
  })
}
export function createErpGlAuxBalance(data) {
  return request({
    url: '/api/demo/erp_gl_aux_balance',
    method: 'post',
    data
  })
}
export function updateErpGlAuxBalance(id, data) {
  return request({
    url: '/api/demo/erp_gl_aux_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAuxBalance(id) {
  return request({
    url: `/api/demo/erp_gl_aux_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
