import request, { toPageData } from '@/utils/request'

// 补货建议接口：erp_inv_reorder（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReorderList(params) {
  return request({
    url: '/api/demo/erp_inv_reorder/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReorder(params) {
  return request({
    url: '/api/demo/erp_inv_reorder/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReorderDetail(id) {
  return request({
    url: `/api/demo/erp_inv_reorder/${id}`,
    method: 'get'
  })
}
export function createErpInvReorder(data) {
  return request({
    url: '/api/demo/erp_inv_reorder',
    method: 'post',
    data
  })
}
export function updateErpInvReorder(id, data) {
  return request({
    url: '/api/demo/erp_inv_reorder',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReorder(id) {
  return request({
    url: `/api/demo/erp_inv_reorder/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
