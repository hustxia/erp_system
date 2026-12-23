import request, { toPageData } from '@/utils/request'

// 工装领用接口：erp_tooling_usage（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpToolingUsageList(params) {
  return request({
    url: '/api/demo/erp_tooling_usage/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpToolingUsage(params) {
  return request({
    url: '/api/demo/erp_tooling_usage/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpToolingUsageDetail(id) {
  return request({
    url: `/api/demo/erp_tooling_usage/${id}`,
    method: 'get'
  })
}
export function createErpToolingUsage(data) {
  return request({
    url: '/api/demo/erp_tooling_usage',
    method: 'post',
    data
  })
}
export function updateErpToolingUsage(id, data) {
  return request({
    url: '/api/demo/erp_tooling_usage',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpToolingUsage(id) {
  return request({
    url: `/api/demo/erp_tooling_usage/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
