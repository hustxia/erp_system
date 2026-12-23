import request, { toPageData } from '@/utils/request'

// 工序档案接口：erp_operation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOperationList(params) {
  return request({
    url: '/api/demo/erp_operation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOperation(params) {
  return request({
    url: '/api/demo/erp_operation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOperationDetail(id) {
  return request({
    url: `/api/demo/erp_operation/${id}`,
    method: 'get'
  })
}
export function createErpOperation(data) {
  return request({
    url: '/api/demo/erp_operation',
    method: 'post',
    data
  })
}
export function updateErpOperation(id, data) {
  return request({
    url: '/api/demo/erp_operation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOperation(id) {
  return request({
    url: `/api/demo/erp_operation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
