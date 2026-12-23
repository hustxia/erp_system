import request, { toPageData } from '@/utils/request'

// 发货单接口：erp_so_delivery（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoDeliveryList(params) {
  return request({
    url: '/api/demo/erp_so_delivery/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoDelivery(params) {
  return request({
    url: '/api/demo/erp_so_delivery/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoDeliveryDetail(id) {
  return request({
    url: `/api/demo/erp_so_delivery/${id}`,
    method: 'get'
  })
}
export function createErpSoDelivery(data) {
  return request({
    url: '/api/demo/erp_so_delivery',
    method: 'post',
    data
  })
}
export function updateErpSoDelivery(id, data) {
  return request({
    url: '/api/demo/erp_so_delivery',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoDelivery(id) {
  return request({
    url: `/api/demo/erp_so_delivery/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
