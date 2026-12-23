import request, { toPageData } from '@/utils/request'

// 数据权限范围接口：erp_data_scope（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpDataScopeList(params) {
  return request({
    url: '/api/demo/erp_data_scope/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpDataScope(params) {
  return request({
    url: '/api/demo/erp_data_scope/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpDataScopeDetail(id) {
  return request({
    url: `/api/demo/erp_data_scope/${id}`,
    method: 'get'
  })
}
export function createErpDataScope(data) {
  return request({
    url: '/api/demo/erp_data_scope',
    method: 'post',
    data
  })
}
export function updateErpDataScope(id, data) {
  return request({
    url: '/api/demo/erp_data_scope',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpDataScope(id) {
  return request({
    url: `/api/demo/erp_data_scope/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
