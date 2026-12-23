import request, { toPageData } from '@/utils/request'

// 调拨单接口：erp_inv_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvTransferList(params) {
  return request({
    url: '/api/demo/erp_inv_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvTransfer(params) {
  return request({
    url: '/api/demo/erp_inv_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvTransferDetail(id) {
  return request({
    url: `/api/demo/erp_inv_transfer/${id}`,
    method: 'get'
  })
}
export function createErpInvTransfer(data) {
  return request({
    url: '/api/demo/erp_inv_transfer',
    method: 'post',
    data
  })
}
export function updateErpInvTransfer(id, data) {
  return request({
    url: '/api/demo/erp_inv_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvTransfer(id) {
  return request({
    url: `/api/demo/erp_inv_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
