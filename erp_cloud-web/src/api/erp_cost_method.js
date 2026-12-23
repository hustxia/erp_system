import request, { toPageData } from '@/utils/request'

// 计价方法接口：erp_cost_method（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostMethodList(params) {
  return request({
    url: '/api/demo/erp_cost_method/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostMethod(params) {
  return request({
    url: '/api/demo/erp_cost_method/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostMethodDetail(id) {
  return request({
    url: `/api/demo/erp_cost_method/${id}`,
    method: 'get'
  })
}
export function createErpCostMethod(data) {
  return request({
    url: '/api/demo/erp_cost_method',
    method: 'post',
    data
  })
}
export function updateErpCostMethod(id, data) {
  return request({
    url: '/api/demo/erp_cost_method',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostMethod(id) {
  return request({
    url: `/api/demo/erp_cost_method/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
