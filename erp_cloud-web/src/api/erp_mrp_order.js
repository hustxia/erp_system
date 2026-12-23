import request, { toPageData } from '@/utils/request'

// 计划订单接口：erp_mrp_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpOrderList(params) {
  return request({
    url: '/api/demo/erp_mrp_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpOrder(params) {
  return request({
    url: '/api/demo/erp_mrp_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpOrderDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_order/${id}`,
    method: 'get'
  })
}
export function createErpMrpOrder(data) {
  return request({
    url: '/api/demo/erp_mrp_order',
    method: 'post',
    data
  })
}
export function updateErpMrpOrder(id, data) {
  return request({
    url: '/api/demo/erp_mrp_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpOrder(id) {
  return request({
    url: `/api/demo/erp_mrp_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
