import request, { toPageData } from '@/utils/request'

// 检验计划接口：erp_qm_inspection_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmInspectionPlanList(params) {
  return request({
    url: '/api/demo/erp_qm_inspection_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmInspectionPlan(params) {
  return request({
    url: '/api/demo/erp_qm_inspection_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmInspectionPlanDetail(id) {
  return request({
    url: `/api/demo/erp_qm_inspection_plan/${id}`,
    method: 'get'
  })
}
export function createErpQmInspectionPlan(data) {
  return request({
    url: '/api/demo/erp_qm_inspection_plan',
    method: 'post',
    data
  })
}
export function updateErpQmInspectionPlan(id, data) {
  return request({
    url: '/api/demo/erp_qm_inspection_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmInspectionPlan(id) {
  return request({
    url: `/api/demo/erp_qm_inspection_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
