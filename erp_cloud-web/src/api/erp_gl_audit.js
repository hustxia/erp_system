import request, { toPageData } from '@/utils/request'

// 财务审计接口：erp_gl_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAuditList(params) {
  return request({
    url: '/api/demo/erp_gl_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAudit(params) {
  return request({
    url: '/api/demo/erp_gl_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAuditDetail(id) {
  return request({
    url: `/api/demo/erp_gl_audit/${id}`,
    method: 'get'
  })
}
export function createErpGlAudit(data) {
  return request({
    url: '/api/demo/erp_gl_audit',
    method: 'post',
    data
  })
}
export function updateErpGlAudit(id, data) {
  return request({
    url: '/api/demo/erp_gl_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAudit(id) {
  return request({
    url: `/api/demo/erp_gl_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
