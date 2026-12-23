import request, { toPageData } from '@/utils/request'

// 转固单接口：erp_fa_cip_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaCipTransferList(params) {
  return request({
    url: '/api/demo/erp_fa_cip_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaCipTransfer(params) {
  return request({
    url: '/api/demo/erp_fa_cip_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaCipTransferDetail(id) {
  return request({
    url: `/api/demo/erp_fa_cip_transfer/${id}`,
    method: 'get'
  })
}
export function createErpFaCipTransfer(data) {
  return request({
    url: '/api/demo/erp_fa_cip_transfer',
    method: 'post',
    data
  })
}
export function updateErpFaCipTransfer(id, data) {
  return request({
    url: '/api/demo/erp_fa_cip_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaCipTransfer(id) {
  return request({
    url: `/api/demo/erp_fa_cip_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
