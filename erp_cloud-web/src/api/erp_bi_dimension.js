import request, { toPageData } from '@/utils/request'

// 分析维度接口：erp_bi_dimension（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDimensionList(params) {
  return request({
    url: '/api/demo/erp_bi_dimension/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDimensionOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_dimension/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDimension(params) {
  return request({
    url: '/api/demo/erp_bi_dimension/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDimensionDetail(id) {
  return request({
    url: `/api/demo/erp_bi_dimension/${id}`,
    method: 'get'
  })
}
export function createErpBiDimension(data) {
  return request({
    url: '/api/demo/erp_bi_dimension',
    method: 'post',
    data
  })
}
export function updateErpBiDimension(id, data) {
  return request({
    url: '/api/demo/erp_bi_dimension',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDimension(id) {
  return request({
    url: `/api/demo/erp_bi_dimension/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
