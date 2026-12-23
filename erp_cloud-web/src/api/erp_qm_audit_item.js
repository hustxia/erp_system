import request, { toPageData } from '@/utils/request'

// 审核明细接口：erp_qm_audit_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmAuditItemList(params) {
  return request({
    url: '/api/demo/erp_qm_audit_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmAuditItem(params) {
  return request({
    url: '/api/demo/erp_qm_audit_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmAuditItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_audit_item/${id}`,
    method: 'get'
  })
}
export function createErpQmAuditItem(data) {
  return request({
    url: '/api/demo/erp_qm_audit_item',
    method: 'post',
    data
  })
}
export function updateErpQmAuditItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_audit_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmAuditItem(id) {
  return request({
    url: `/api/demo/erp_qm_audit_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
