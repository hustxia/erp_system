import request, { toPageData } from '@/utils/request'

// 盘点单接口：erp_inv_count（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvCountList(params) {
  return request({
    url: '/api/demo/erp_inv_count/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvCount(params) {
  return request({
    url: '/api/demo/erp_inv_count/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvCountDetail(id) {
  return request({
    url: `/api/demo/erp_inv_count/${id}`,
    method: 'get'
  })
}
export function createErpInvCount(data) {
  return request({
    url: '/api/demo/erp_inv_count',
    method: 'post',
    data
  })
}
export function updateErpInvCount(id, data) {
  return request({
    url: '/api/demo/erp_inv_count',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvCount(id) {
  return request({
    url: `/api/demo/erp_inv_count/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
