import request, { toPageData } from '@/utils/request'

// 批次库存接口：erp_inv_batch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvBatchList(params) {
  return request({
    url: '/api/demo/erp_inv_batch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvBatch(params) {
  return request({
    url: '/api/demo/erp_inv_batch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvBatchDetail(id) {
  return request({
    url: `/api/demo/erp_inv_batch/${id}`,
    method: 'get'
  })
}
export function createErpInvBatch(data) {
  return request({
    url: '/api/demo/erp_inv_batch',
    method: 'post',
    data
  })
}
export function updateErpInvBatch(id, data) {
  return request({
    url: '/api/demo/erp_inv_batch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvBatch(id) {
  return request({
    url: `/api/demo/erp_inv_batch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
