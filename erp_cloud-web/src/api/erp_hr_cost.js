import request, { toPageData } from '@/utils/request'

// 人力成本接口：erp_hr_cost（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrCostList(params) {
  return request({
    url: '/api/demo/erp_hr_cost/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrCost(params) {
  return request({
    url: '/api/demo/erp_hr_cost/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrCostDetail(id) {
  return request({
    url: `/api/demo/erp_hr_cost/${id}`,
    method: 'get'
  })
}
export function createErpHrCost(data) {
  return request({
    url: '/api/demo/erp_hr_cost',
    method: 'post',
    data
  })
}
export function updateErpHrCost(id, data) {
  return request({
    url: '/api/demo/erp_hr_cost',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrCost(id) {
  return request({
    url: `/api/demo/erp_hr_cost/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
