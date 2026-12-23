import request, { toPageData } from '@/utils/request'

// 成本对象接口：erp_cost_object（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostObjectList(params) {
  return request({
    url: '/api/demo/erp_cost_object/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostObject(params) {
  return request({
    url: '/api/demo/erp_cost_object/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostObjectDetail(id) {
  return request({
    url: `/api/demo/erp_cost_object/${id}`,
    method: 'get'
  })
}
export function createErpCostObject(data) {
  return request({
    url: '/api/demo/erp_cost_object',
    method: 'post',
    data
  })
}
export function updateErpCostObject(id, data) {
  return request({
    url: '/api/demo/erp_cost_object',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostObject(id) {
  return request({
    url: `/api/demo/erp_cost_object/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
