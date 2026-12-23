import request, { toPageData } from '@/utils/request'

// 工单物料计划接口：erp_wo_material_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoMaterialPlanList(params) {
  return request({
    url: '/api/demo/erp_wo_material_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoMaterialPlan(params) {
  return request({
    url: '/api/demo/erp_wo_material_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoMaterialPlanDetail(id) {
  return request({
    url: `/api/demo/erp_wo_material_plan/${id}`,
    method: 'get'
  })
}
export function createErpWoMaterialPlan(data) {
  return request({
    url: '/api/demo/erp_wo_material_plan',
    method: 'post',
    data
  })
}
export function updateErpWoMaterialPlan(id, data) {
  return request({
    url: '/api/demo/erp_wo_material_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoMaterialPlan(id) {
  return request({
    url: `/api/demo/erp_wo_material_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
