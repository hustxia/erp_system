import request, { toPageData } from '@/utils/request'

// 销售订单接口：erp_so_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoOrderList(params) {
  return request({
    url: '/api/demo/erp_so_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoOrder(params) {
  return request({
    url: '/api/demo/erp_so_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoOrderDetail(id) {
  return request({
    url: `/api/demo/erp_so_order/${id}`,
    method: 'get'
  })
}
export function createErpSoOrder(data) {
  return request({
    url: '/api/demo/erp_so_order',
    method: 'post',
    data
  })
}
export function updateErpSoOrder(id, data) {
  return request({
    url: '/api/demo/erp_so_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoOrder(id) {
  return request({
    url: `/api/demo/erp_so_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
