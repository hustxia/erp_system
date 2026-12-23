import request, { toPageData } from '@/utils/request'

// 成本中心接口：erp_cost_center（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostCenterList(params) {
  return request({
    url: '/api/demo/erp_cost_center/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostCenter(params) {
  return request({
    url: '/api/demo/erp_cost_center/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostCenterDetail(id) {
  return request({
    url: `/api/demo/erp_cost_center/${id}`,
    method: 'get'
  })
}
export function createErpCostCenter(data) {
  return request({
    url: '/api/demo/erp_cost_center',
    method: 'post',
    data
  })
}
export function updateErpCostCenter(id, data) {
  return request({
    url: '/api/demo/erp_cost_center',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostCenter(id) {
  return request({
    url: `/api/demo/erp_cost_center/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
