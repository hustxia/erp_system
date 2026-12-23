import request, { toPageData } from '@/utils/request'

// 报表分享接口：erp_bi_share（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiShareList(params) {
  return request({
    url: '/api/demo/erp_bi_share/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiShareOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_share/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiShare(params) {
  return request({
    url: '/api/demo/erp_bi_share/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiShareDetail(id) {
  return request({
    url: `/api/demo/erp_bi_share/${id}`,
    method: 'get'
  })
}
export function createErpBiShare(data) {
  return request({
    url: '/api/demo/erp_bi_share',
    method: 'post',
    data
  })
}
export function updateErpBiShare(id, data) {
  return request({
    url: '/api/demo/erp_bi_share',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiShare(id) {
  return request({
    url: `/api/demo/erp_bi_share/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
