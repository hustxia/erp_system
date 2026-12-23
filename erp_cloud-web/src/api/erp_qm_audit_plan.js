import request, { toPageData } from '@/utils/request'

// 审核计划接口：erp_qm_audit_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmAuditPlanList(params) {
  return request({
    url: '/api/demo/erp_qm_audit_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmAuditPlan(params) {
  return request({
    url: '/api/demo/erp_qm_audit_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmAuditPlanDetail(id) {
  return request({
    url: `/api/demo/erp_qm_audit_plan/${id}`,
    method: 'get'
  })
}
export function createErpQmAuditPlan(data) {
  return request({
    url: '/api/demo/erp_qm_audit_plan',
    method: 'post',
    data
  })
}
export function updateErpQmAuditPlan(id, data) {
  return request({
    url: '/api/demo/erp_qm_audit_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmAuditPlan(id) {
  return request({
    url: `/api/demo/erp_qm_audit_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
