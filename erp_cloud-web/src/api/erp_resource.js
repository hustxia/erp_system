import request, { toPageData } from '@/utils/request'

// 资源档案接口：erp_resource（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpResourceList(params) {
  return request({
    url: '/api/demo/erp_resource/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpResource(params) {
  return request({
    url: '/api/demo/erp_resource/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpResourceDetail(id) {
  return request({
    url: `/api/demo/erp_resource/${id}`,
    method: 'get'
  })
}
export function createErpResource(data) {
  return request({
    url: '/api/demo/erp_resource',
    method: 'post',
    data
  })
}
export function updateErpResource(id, data) {
  return request({
    url: '/api/demo/erp_resource',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpResource(id) {
  return request({
    url: `/api/demo/erp_resource/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
