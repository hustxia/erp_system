import request, { toPageData } from '@/utils/request'

// 查询定义接口：erp_bi_query（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiQueryList(params) {
  return request({
    url: '/api/demo/erp_bi_query/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiQueryOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_query/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiQuery(params) {
  return request({
    url: '/api/demo/erp_bi_query/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiQueryDetail(id) {
  return request({
    url: `/api/demo/erp_bi_query/${id}`,
    method: 'get'
  })
}
export function createErpBiQuery(data) {
  return request({
    url: '/api/demo/erp_bi_query',
    method: 'post',
    data
  })
}
export function updateErpBiQuery(id, data) {
  return request({
    url: '/api/demo/erp_bi_query',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiQuery(id) {
  return request({
    url: `/api/demo/erp_bi_query/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
