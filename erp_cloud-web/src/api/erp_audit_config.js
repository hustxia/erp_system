import request, { toPageData } from '@/utils/request'

// 审计配置接口：erp_audit_config（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpAuditConfigList(params) {
  return request({
    url: '/api/demo/erp_audit_config/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpAuditConfig(params) {
  return request({
    url: '/api/demo/erp_audit_config/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpAuditConfigDetail(id) {
  return request({
    url: `/api/demo/erp_audit_config/${id}`,
    method: 'get'
  })
}
export function createErpAuditConfig(data) {
  return request({
    url: '/api/demo/erp_audit_config',
    method: 'post',
    data
  })
}
export function updateErpAuditConfig(id, data) {
  return request({
    url: '/api/demo/erp_audit_config',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpAuditConfig(id) {
  return request({
    url: `/api/demo/erp_audit_config/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
