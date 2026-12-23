import request, { toPageData } from '@/utils/request'

// 债权转让接口：erp_ar_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArTransferList(params) {
  return request({
    url: '/api/demo/erp_ar_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArTransfer(params) {
  return request({
    url: '/api/demo/erp_ar_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArTransferDetail(id) {
  return request({
    url: `/api/demo/erp_ar_transfer/${id}`,
    method: 'get'
  })
}
export function createErpArTransfer(data) {
  return request({
    url: '/api/demo/erp_ar_transfer',
    method: 'post',
    data
  })
}
export function updateErpArTransfer(id, data) {
  return request({
    url: '/api/demo/erp_ar_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArTransfer(id) {
  return request({
    url: `/api/demo/erp_ar_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
