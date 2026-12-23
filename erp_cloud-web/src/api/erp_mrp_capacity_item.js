import request, { toPageData } from '@/utils/request'

// 产能明细接口：erp_mrp_capacity_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpCapacityItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_capacity_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpCapacityItem(params) {
  return request({
    url: '/api/demo/erp_mrp_capacity_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpCapacityItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_capacity_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpCapacityItem(data) {
  return request({
    url: '/api/demo/erp_mrp_capacity_item',
    method: 'post',
    data
  })
}
export function updateErpMrpCapacityItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_capacity_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpCapacityItem(id) {
  return request({
    url: `/api/demo/erp_mrp_capacity_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
