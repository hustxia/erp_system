import request, { toPageData } from '@/utils/request'

// 资产标签接口：erp_fa_tag（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaTagList(params) {
  return request({
    url: '/api/demo/erp_fa_tag/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaTag(params) {
  return request({
    url: '/api/demo/erp_fa_tag/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaTagDetail(id) {
  return request({
    url: `/api/demo/erp_fa_tag/${id}`,
    method: 'get'
  })
}
export function createErpFaTag(data) {
  return request({
    url: '/api/demo/erp_fa_tag',
    method: 'post',
    data
  })
}
export function updateErpFaTag(id, data) {
  return request({
    url: '/api/demo/erp_fa_tag',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaTag(id) {
  return request({
    url: `/api/demo/erp_fa_tag/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
