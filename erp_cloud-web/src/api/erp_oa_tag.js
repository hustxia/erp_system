import request, { toPageData } from '@/utils/request'

// 标签接口：erp_oa_tag（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaTagList(params) {
  return request({
    url: '/api/demo/erp_oa_tag/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaTag(params) {
  return request({
    url: '/api/demo/erp_oa_tag/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaTagDetail(id) {
  return request({
    url: `/api/demo/erp_oa_tag/${id}`,
    method: 'get'
  })
}
export function createErpOaTag(data) {
  return request({
    url: '/api/demo/erp_oa_tag',
    method: 'post',
    data
  })
}
export function updateErpOaTag(id, data) {
  return request({
    url: '/api/demo/erp_oa_tag',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaTag(id) {
  return request({
    url: `/api/demo/erp_oa_tag/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
