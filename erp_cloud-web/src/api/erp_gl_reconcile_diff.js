import request, { toPageData } from '@/utils/request'

// 对账差异接口：erp_gl_reconcile_diff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlReconcileDiffList(params) {
  return request({
    url: '/api/demo/erp_gl_reconcile_diff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlReconcileDiff(params) {
  return request({
    url: '/api/demo/erp_gl_reconcile_diff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlReconcileDiffDetail(id) {
  return request({
    url: `/api/demo/erp_gl_reconcile_diff/${id}`,
    method: 'get'
  })
}
export function createErpGlReconcileDiff(data) {
  return request({
    url: '/api/demo/erp_gl_reconcile_diff',
    method: 'post',
    data
  })
}
export function updateErpGlReconcileDiff(id, data) {
  return request({
    url: '/api/demo/erp_gl_reconcile_diff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlReconcileDiff(id) {
  return request({
    url: `/api/demo/erp_gl_reconcile_diff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
