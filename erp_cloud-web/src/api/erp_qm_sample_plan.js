import request, { toPageData } from '@/utils/request'

// 抽样计划接口：erp_qm_sample_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmSamplePlanList(params) {
  return request({
    url: '/api/demo/erp_qm_sample_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmSamplePlan(params) {
  return request({
    url: '/api/demo/erp_qm_sample_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmSamplePlanDetail(id) {
  return request({
    url: `/api/demo/erp_qm_sample_plan/${id}`,
    method: 'get'
  })
}
export function createErpQmSamplePlan(data) {
  return request({
    url: '/api/demo/erp_qm_sample_plan',
    method: 'post',
    data
  })
}
export function updateErpQmSamplePlan(id, data) {
  return request({
    url: '/api/demo/erp_qm_sample_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmSamplePlan(id) {
  return request({
    url: `/api/demo/erp_qm_sample_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
