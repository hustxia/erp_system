import request, { toPageData } from '@/utils/request'

// 总账对账接口：erp_gl_reconcile（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlReconcileList(params) {
  return request({
    url: '/api/demo/erp_gl_reconcile/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlReconcile(params) {
  return request({
    url: '/api/demo/erp_gl_reconcile/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlReconcileDetail(id) {
  return request({
    url: `/api/demo/erp_gl_reconcile/${id}`,
    method: 'get'
  })
}
export function createErpGlReconcile(data) {
  return request({
    url: '/api/demo/erp_gl_reconcile',
    method: 'post',
    data
  })
}
export function updateErpGlReconcile(id, data) {
  return request({
    url: '/api/demo/erp_gl_reconcile',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlReconcile(id) {
  return request({
    url: `/api/demo/erp_gl_reconcile/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
