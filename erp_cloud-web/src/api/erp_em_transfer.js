import request, { toPageData } from '@/utils/request'

// 设备调拨接口：erp_em_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmTransferList(params) {
  return request({
    url: '/api/demo/erp_em_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmTransfer(params) {
  return request({
    url: '/api/demo/erp_em_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmTransferDetail(id) {
  return request({
    url: `/api/demo/erp_em_transfer/${id}`,
    method: 'get'
  })
}
export function createErpEmTransfer(data) {
  return request({
    url: '/api/demo/erp_em_transfer',
    method: 'post',
    data
  })
}
export function updateErpEmTransfer(id, data) {
  return request({
    url: '/api/demo/erp_em_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmTransfer(id) {
  return request({
    url: `/api/demo/erp_em_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
