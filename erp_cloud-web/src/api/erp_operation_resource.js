import request, { toPageData } from '@/utils/request'

// 工序资源接口：erp_operation_resource（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOperationResourceList(params) {
  return request({
    url: '/api/demo/erp_operation_resource/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOperationResource(params) {
  return request({
    url: '/api/demo/erp_operation_resource/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOperationResourceDetail(id) {
  return request({
    url: `/api/demo/erp_operation_resource/${id}`,
    method: 'get'
  })
}
export function createErpOperationResource(data) {
  return request({
    url: '/api/demo/erp_operation_resource',
    method: 'post',
    data
  })
}
export function updateErpOperationResource(id, data) {
  return request({
    url: '/api/demo/erp_operation_resource',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOperationResource(id) {
  return request({
    url: `/api/demo/erp_operation_resource/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
