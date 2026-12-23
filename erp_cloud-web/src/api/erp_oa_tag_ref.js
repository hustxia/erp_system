import request, { toPageData } from '@/utils/request'

// 标签关联接口：erp_oa_tag_ref（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaTagRefList(params) {
  return request({
    url: '/api/demo/erp_oa_tag_ref/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaTagRef(params) {
  return request({
    url: '/api/demo/erp_oa_tag_ref/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaTagRefDetail(id) {
  return request({
    url: `/api/demo/erp_oa_tag_ref/${id}`,
    method: 'get'
  })
}
export function createErpOaTagRef(data) {
  return request({
    url: '/api/demo/erp_oa_tag_ref',
    method: 'post',
    data
  })
}
export function updateErpOaTagRef(id, data) {
  return request({
    url: '/api/demo/erp_oa_tag_ref',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaTagRef(id) {
  return request({
    url: `/api/demo/erp_oa_tag_ref/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
