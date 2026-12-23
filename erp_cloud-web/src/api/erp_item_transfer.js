import request, { toPageData } from '@/utils/request'

// 物料转换接口：erp_item_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemTransferList(params) {
  return request({
    url: '/api/demo/erp_item_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemTransfer(params) {
  return request({
    url: '/api/demo/erp_item_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemTransferDetail(id) {
  return request({
    url: `/api/demo/erp_item_transfer/${id}`,
    method: 'get'
  })
}
export function createErpItemTransfer(data) {
  return request({
    url: '/api/demo/erp_item_transfer',
    method: 'post',
    data
  })
}
export function updateErpItemTransfer(id, data) {
  return request({
    url: '/api/demo/erp_item_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemTransfer(id) {
  return request({
    url: `/api/demo/erp_item_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
