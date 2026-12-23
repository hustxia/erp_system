import request, { toPageData } from '@/utils/request'

// 计划订单明细接口：erp_mrp_order_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpOrderItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_order_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpOrderItem(params) {
  return request({
    url: '/api/demo/erp_mrp_order_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpOrderItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_order_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpOrderItem(data) {
  return request({
    url: '/api/demo/erp_mrp_order_item',
    method: 'post',
    data
  })
}
export function updateErpMrpOrderItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_order_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpOrderItem(id) {
  return request({
    url: `/api/demo/erp_mrp_order_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
