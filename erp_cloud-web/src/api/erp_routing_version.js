import request, { toPageData } from '@/utils/request'

// 工艺版本接口：erp_routing_version（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRoutingVersionList(params) {
  return request({
    url: '/api/demo/erp_routing_version/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRoutingVersion(params) {
  return request({
    url: '/api/demo/erp_routing_version/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRoutingVersionDetail(id) {
  return request({
    url: `/api/demo/erp_routing_version/${id}`,
    method: 'get'
  })
}
export function createErpRoutingVersion(data) {
  return request({
    url: '/api/demo/erp_routing_version',
    method: 'post',
    data
  })
}
export function updateErpRoutingVersion(id, data) {
  return request({
    url: '/api/demo/erp_routing_version',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRoutingVersion(id) {
  return request({
    url: `/api/demo/erp_routing_version/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
