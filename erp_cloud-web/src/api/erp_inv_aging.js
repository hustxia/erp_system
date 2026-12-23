import request, { toPageData } from '@/utils/request'

// 库龄分析接口：erp_inv_aging（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvAgingList(params) {
  return request({
    url: '/api/demo/erp_inv_aging/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvAging(params) {
  return request({
    url: '/api/demo/erp_inv_aging/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvAgingDetail(id) {
  return request({
    url: `/api/demo/erp_inv_aging/${id}`,
    method: 'get'
  })
}
export function createErpInvAging(data) {
  return request({
    url: '/api/demo/erp_inv_aging',
    method: 'post',
    data
  })
}
export function updateErpInvAging(id, data) {
  return request({
    url: '/api/demo/erp_inv_aging',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvAging(id) {
  return request({
    url: `/api/demo/erp_inv_aging/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
