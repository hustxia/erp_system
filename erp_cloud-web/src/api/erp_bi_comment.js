import request, { toPageData } from '@/utils/request'

// 报表评论接口：erp_bi_comment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiCommentList(params) {
  return request({
    url: '/api/demo/erp_bi_comment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiCommentOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_comment/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiComment(params) {
  return request({
    url: '/api/demo/erp_bi_comment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiCommentDetail(id) {
  return request({
    url: `/api/demo/erp_bi_comment/${id}`,
    method: 'get'
  })
}
export function createErpBiComment(data) {
  return request({
    url: '/api/demo/erp_bi_comment',
    method: 'post',
    data
  })
}
export function updateErpBiComment(id, data) {
  return request({
    url: '/api/demo/erp_bi_comment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiComment(id) {
  return request({
    url: `/api/demo/erp_bi_comment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
