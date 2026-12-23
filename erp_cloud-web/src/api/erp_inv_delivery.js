import request, { toPageData } from '@/utils/request'

// 发料单接口：erp_inv_delivery（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvDeliveryList(params) {
  return request({
    url: '/api/demo/erp_inv_delivery/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvDelivery(params) {
  return request({
    url: '/api/demo/erp_inv_delivery/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvDeliveryDetail(id) {
  return request({
    url: `/api/demo/erp_inv_delivery/${id}`,
    method: 'get'
  })
}
export function createErpInvDelivery(data) {
  return request({
    url: '/api/demo/erp_inv_delivery',
    method: 'post',
    data
  })
}
export function updateErpInvDelivery(id, data) {
  return request({
    url: '/api/demo/erp_inv_delivery',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvDelivery(id) {
  return request({
    url: `/api/demo/erp_inv_delivery/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
