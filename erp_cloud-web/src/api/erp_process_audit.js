import request, { toPageData } from '@/utils/request'

// 工艺审计接口：erp_process_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProcessAuditList(params) {
  return request({
    url: '/api/demo/erp_process_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProcessAudit(params) {
  return request({
    url: '/api/demo/erp_process_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProcessAuditDetail(id) {
  return request({
    url: `/api/demo/erp_process_audit/${id}`,
    method: 'get'
  })
}
export function createErpProcessAudit(data) {
  return request({
    url: '/api/demo/erp_process_audit',
    method: 'post',
    data
  })
}
export function updateErpProcessAudit(id, data) {
  return request({
    url: '/api/demo/erp_process_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProcessAudit(id) {
  return request({
    url: `/api/demo/erp_process_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
