import request, { toPageData } from '@/utils/request'

// 工序明细接口：erp_routing_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRoutingItemList(params) {
  return request({
    url: '/api/demo/erp_routing_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRoutingItem(params) {
  return request({
    url: '/api/demo/erp_routing_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRoutingItemDetail(id) {
  return request({
    url: `/api/demo/erp_routing_item/${id}`,
    method: 'get'
  })
}
export function createErpRoutingItem(data) {
  return request({
    url: '/api/demo/erp_routing_item',
    method: 'post',
    data
  })
}
export function updateErpRoutingItem(id, data) {
  return request({
    url: '/api/demo/erp_routing_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRoutingItem(id) {
  return request({
    url: `/api/demo/erp_routing_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
