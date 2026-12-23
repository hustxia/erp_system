import request, { toPageData } from '@/utils/request'

// 批次追溯接口：erp_inv_batch_trace（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvBatchTraceList(params) {
  return request({
    url: '/api/demo/erp_inv_batch_trace/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvBatchTrace(params) {
  return request({
    url: '/api/demo/erp_inv_batch_trace/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvBatchTraceDetail(id) {
  return request({
    url: `/api/demo/erp_inv_batch_trace/${id}`,
    method: 'get'
  })
}
export function createErpInvBatchTrace(data) {
  return request({
    url: '/api/demo/erp_inv_batch_trace',
    method: 'post',
    data
  })
}
export function updateErpInvBatchTrace(id, data) {
  return request({
    url: '/api/demo/erp_inv_batch_trace',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvBatchTrace(id) {
  return request({
    url: `/api/demo/erp_inv_batch_trace/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
