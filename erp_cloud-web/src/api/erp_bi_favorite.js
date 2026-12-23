import request, { toPageData } from '@/utils/request'

// 我的收藏接口：erp_bi_favorite（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiFavoriteList(params) {
  return request({
    url: '/api/demo/erp_bi_favorite/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiFavoriteOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_favorite/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiFavorite(params) {
  return request({
    url: '/api/demo/erp_bi_favorite/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiFavoriteDetail(id) {
  return request({
    url: `/api/demo/erp_bi_favorite/${id}`,
    method: 'get'
  })
}
export function createErpBiFavorite(data) {
  return request({
    url: '/api/demo/erp_bi_favorite',
    method: 'post',
    data
  })
}
export function updateErpBiFavorite(id, data) {
  return request({
    url: '/api/demo/erp_bi_favorite',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiFavorite(id) {
  return request({
    url: `/api/demo/erp_bi_favorite/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
