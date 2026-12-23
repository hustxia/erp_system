import request, { toPageData } from '@/utils/request'

// 采购审计接口：erp_po_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoAuditList(params) {
  return request({
    url: '/api/demo/erp_po_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoAudit(params) {
  return request({
    url: '/api/demo/erp_po_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoAuditDetail(id) {
  return request({
    url: `/api/demo/erp_po_audit/${id}`,
    method: 'get'
  })
}
export function createErpPoAudit(data) {
  return request({
    url: '/api/demo/erp_po_audit',
    method: 'post',
    data
  })
}
export function updateErpPoAudit(id, data) {
  return request({
    url: '/api/demo/erp_po_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoAudit(id) {
  return request({
    url: `/api/demo/erp_po_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
