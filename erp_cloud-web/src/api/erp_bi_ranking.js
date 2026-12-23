import request, { toPageData } from '@/utils/request'

// 排名分析接口：erp_bi_ranking（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiRankingList(params) {
  return request({
    url: '/api/demo/erp_bi_ranking/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiRankingOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_ranking/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiRanking(params) {
  return request({
    url: '/api/demo/erp_bi_ranking/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiRankingDetail(id) {
  return request({
    url: `/api/demo/erp_bi_ranking/${id}`,
    method: 'get'
  })
}
export function createErpBiRanking(data) {
  return request({
    url: '/api/demo/erp_bi_ranking',
    method: 'post',
    data
  })
}
export function updateErpBiRanking(id, data) {
  return request({
    url: '/api/demo/erp_bi_ranking',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiRanking(id) {
  return request({
    url: `/api/demo/erp_bi_ranking/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
