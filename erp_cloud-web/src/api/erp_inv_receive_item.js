import request, { toPageData } from '@/utils/request'

// 收料明细接口：erp_inv_receive_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReceiveItemList(params) {
  return request({
    url: '/api/demo/erp_inv_receive_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReceiveItem(params) {
  return request({
    url: '/api/demo/erp_inv_receive_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReceiveItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_receive_item/${id}`,
    method: 'get'
  })
}
export function createErpInvReceiveItem(data) {
  return request({
    url: '/api/demo/erp_inv_receive_item',
    method: 'post',
    data
  })
}
export function updateErpInvReceiveItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_receive_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReceiveItem(id) {
  return request({
    url: `/api/demo/erp_inv_receive_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
