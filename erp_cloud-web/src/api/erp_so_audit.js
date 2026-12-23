import request, { toPageData } from '@/utils/request'

// 销售审计接口：erp_so_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoAuditList(params) {
  return request({
    url: '/api/demo/erp_so_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoAudit(params) {
  return request({
    url: '/api/demo/erp_so_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoAuditDetail(id) {
  return request({
    url: `/api/demo/erp_so_audit/${id}`,
    method: 'get'
  })
}
export function createErpSoAudit(data) {
  return request({
    url: '/api/demo/erp_so_audit',
    method: 'post',
    data
  })
}
export function updateErpSoAudit(id, data) {
  return request({
    url: '/api/demo/erp_so_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoAudit(id) {
  return request({
    url: `/api/demo/erp_so_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
