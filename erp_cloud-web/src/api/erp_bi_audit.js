import request, { toPageData } from '@/utils/request'

// 报表审计接口：erp_bi_audit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiAuditList(params) {
  return request({
    url: '/api/demo/erp_bi_audit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiAuditOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_audit/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiAudit(params) {
  return request({
    url: '/api/demo/erp_bi_audit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiAuditDetail(id) {
  return request({
    url: `/api/demo/erp_bi_audit/${id}`,
    method: 'get'
  })
}
export function createErpBiAudit(data) {
  return request({
    url: '/api/demo/erp_bi_audit',
    method: 'post',
    data
  })
}
export function updateErpBiAudit(id, data) {
  return request({
    url: '/api/demo/erp_bi_audit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiAudit(id) {
  return request({
    url: `/api/demo/erp_bi_audit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
