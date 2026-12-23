import request, { toPageData } from '@/utils/request'

// 工艺变更接口：erp_routing_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRoutingChangeList(params) {
  return request({
    url: '/api/demo/erp_routing_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRoutingChange(params) {
  return request({
    url: '/api/demo/erp_routing_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRoutingChangeDetail(id) {
  return request({
    url: `/api/demo/erp_routing_change/${id}`,
    method: 'get'
  })
}
export function createErpRoutingChange(data) {
  return request({
    url: '/api/demo/erp_routing_change',
    method: 'post',
    data
  })
}
export function updateErpRoutingChange(id, data) {
  return request({
    url: '/api/demo/erp_routing_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRoutingChange(id) {
  return request({
    url: `/api/demo/erp_routing_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
