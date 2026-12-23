import request, { toPageData } from '@/utils/request'

// 标准成本明细接口：erp_cost_standard_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostStandardItemList(params) {
  return request({
    url: '/api/demo/erp_cost_standard_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostStandardItem(params) {
  return request({
    url: '/api/demo/erp_cost_standard_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostStandardItemDetail(id) {
  return request({
    url: `/api/demo/erp_cost_standard_item/${id}`,
    method: 'get'
  })
}
export function createErpCostStandardItem(data) {
  return request({
    url: '/api/demo/erp_cost_standard_item',
    method: 'post',
    data
  })
}
export function updateErpCostStandardItem(id, data) {
  return request({
    url: '/api/demo/erp_cost_standard_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostStandardItem(id) {
  return request({
    url: `/api/demo/erp_cost_standard_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
