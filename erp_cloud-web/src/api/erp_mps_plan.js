import request, { toPageData } from '@/utils/request'

// 主生产计划接口：erp_mps_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMpsPlanList(params) {
  return request({
    url: '/api/demo/erp_mps_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMpsPlan(params) {
  return request({
    url: '/api/demo/erp_mps_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMpsPlanDetail(id) {
  return request({
    url: `/api/demo/erp_mps_plan/${id}`,
    method: 'get'
  })
}
export function createErpMpsPlan(data) {
  return request({
    url: '/api/demo/erp_mps_plan',
    method: 'post',
    data
  })
}
export function updateErpMpsPlan(id, data) {
  return request({
    url: '/api/demo/erp_mps_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMpsPlan(id) {
  return request({
    url: `/api/demo/erp_mps_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
