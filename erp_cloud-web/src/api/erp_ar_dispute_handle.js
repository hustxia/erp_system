import request, { toPageData } from '@/utils/request'

// 争议处理接口：erp_ar_dispute_handle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArDisputeHandleList(params) {
  return request({
    url: '/api/demo/erp_ar_dispute_handle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArDisputeHandle(params) {
  return request({
    url: '/api/demo/erp_ar_dispute_handle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArDisputeHandleDetail(id) {
  return request({
    url: `/api/demo/erp_ar_dispute_handle/${id}`,
    method: 'get'
  })
}
export function createErpArDisputeHandle(data) {
  return request({
    url: '/api/demo/erp_ar_dispute_handle',
    method: 'post',
    data
  })
}
export function updateErpArDisputeHandle(id, data) {
  return request({
    url: '/api/demo/erp_ar_dispute_handle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArDisputeHandle(id) {
  return request({
    url: `/api/demo/erp_ar_dispute_handle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
