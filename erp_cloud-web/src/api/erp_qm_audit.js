import request, { toPageData } from '@/utils/request'

// 质量审核接口：erp_qm_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmAuditList(params) {
  return request({
    url: '/api/demo/erp_qm_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmAudit(params) {
  return request({
    url: '/api/demo/erp_qm_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmAuditDetail(id) {
  return request({
    url: `/api/demo/erp_qm_audit/${id}`,
    method: 'get'
  })
}
export function createErpQmAudit(data) {
  return request({
    url: '/api/demo/erp_qm_audit',
    method: 'post',
    data
  })
}
export function updateErpQmAudit(id, data) {
  return request({
    url: '/api/demo/erp_qm_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmAudit(id) {
  return request({
    url: `/api/demo/erp_qm_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
