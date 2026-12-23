import request, { toPageData } from '@/utils/request'

// 盘点差异接口：erp_inv_count_diff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvCountDiffList(params) {
  return request({
    url: '/api/demo/erp_inv_count_diff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvCountDiff(params) {
  return request({
    url: '/api/demo/erp_inv_count_diff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvCountDiffDetail(id) {
  return request({
    url: `/api/demo/erp_inv_count_diff/${id}`,
    method: 'get'
  })
}
export function createErpInvCountDiff(data) {
  return request({
    url: '/api/demo/erp_inv_count_diff',
    method: 'post',
    data
  })
}
export function updateErpInvCountDiff(id, data) {
  return request({
    url: '/api/demo/erp_inv_count_diff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvCountDiff(id) {
  return request({
    url: `/api/demo/erp_inv_count_diff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
