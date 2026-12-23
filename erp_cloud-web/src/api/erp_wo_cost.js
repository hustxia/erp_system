import request, { toPageData } from '@/utils/request'

// 工单成本接口：erp_wo_cost（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoCostList(params) {
  return request({
    url: '/api/demo/erp_wo_cost/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoCost(params) {
  return request({
    url: '/api/demo/erp_wo_cost/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoCostDetail(id) {
  return request({
    url: `/api/demo/erp_wo_cost/${id}`,
    method: 'get'
  })
}
export function createErpWoCost(data) {
  return request({
    url: '/api/demo/erp_wo_cost',
    method: 'post',
    data
  })
}
export function updateErpWoCost(id, data) {
  return request({
    url: '/api/demo/erp_wo_cost',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoCost(id) {
  return request({
    url: `/api/demo/erp_wo_cost/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
