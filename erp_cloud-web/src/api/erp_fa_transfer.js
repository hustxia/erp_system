import request, { toPageData } from '@/utils/request'

// 资产调拨接口：erp_fa_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaTransferList(params) {
  return request({
    url: '/api/demo/erp_fa_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaTransfer(params) {
  return request({
    url: '/api/demo/erp_fa_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaTransferDetail(id) {
  return request({
    url: `/api/demo/erp_fa_transfer/${id}`,
    method: 'get'
  })
}
export function createErpFaTransfer(data) {
  return request({
    url: '/api/demo/erp_fa_transfer',
    method: 'post',
    data
  })
}
export function updateErpFaTransfer(id, data) {
  return request({
    url: '/api/demo/erp_fa_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaTransfer(id) {
  return request({
    url: `/api/demo/erp_fa_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
