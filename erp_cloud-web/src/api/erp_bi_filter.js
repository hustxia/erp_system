import request, { toPageData } from '@/utils/request'

// 筛选条件接口：erp_bi_filter（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiFilterList(params) {
  return request({
    url: '/api/demo/erp_bi_filter/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiFilterOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_filter/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiFilter(params) {
  return request({
    url: '/api/demo/erp_bi_filter/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiFilterDetail(id) {
  return request({
    url: `/api/demo/erp_bi_filter/${id}`,
    method: 'get'
  })
}
export function createErpBiFilter(data) {
  return request({
    url: '/api/demo/erp_bi_filter',
    method: 'post',
    data
  })
}
export function updateErpBiFilter(id, data) {
  return request({
    url: '/api/demo/erp_bi_filter',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiFilter(id) {
  return request({
    url: `/api/demo/erp_bi_filter/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
