import request, { toPageData } from '@/utils/request'

// 分期计划接口：erp_ar_installment_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArInstallmentPlanList(params) {
  return request({
    url: '/api/demo/erp_ar_installment_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArInstallmentPlan(params) {
  return request({
    url: '/api/demo/erp_ar_installment_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArInstallmentPlanDetail(id) {
  return request({
    url: `/api/demo/erp_ar_installment_plan/${id}`,
    method: 'get'
  })
}
export function createErpArInstallmentPlan(data) {
  return request({
    url: '/api/demo/erp_ar_installment_plan',
    method: 'post',
    data
  })
}
export function updateErpArInstallmentPlan(id, data) {
  return request({
    url: '/api/demo/erp_ar_installment_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArInstallmentPlan(id) {
  return request({
    url: `/api/demo/erp_ar_installment_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
