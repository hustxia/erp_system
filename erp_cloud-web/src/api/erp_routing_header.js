import request, { toPageData } from '@/utils/request'

// 工艺路线接口：erp_routing_header（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRoutingHeaderList(params) {
  return request({
    url: '/api/demo/erp_routing_header/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRoutingHeader(params) {
  return request({
    url: '/api/demo/erp_routing_header/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRoutingHeaderDetail(id) {
  return request({
    url: `/api/demo/erp_routing_header/${id}`,
    method: 'get'
  })
}
export function createErpRoutingHeader(data) {
  return request({
    url: '/api/demo/erp_routing_header',
    method: 'post',
    data
  })
}
export function updateErpRoutingHeader(id, data) {
  return request({
    url: '/api/demo/erp_routing_header',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRoutingHeader(id) {
  return request({
    url: `/api/demo/erp_routing_header/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
