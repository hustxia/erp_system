import request, { toPageData } from '@/utils/request'

// 收料单接口：erp_inv_receive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReceiveList(params) {
  return request({
    url: '/api/demo/erp_inv_receive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReceive(params) {
  return request({
    url: '/api/demo/erp_inv_receive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReceiveDetail(id) {
  return request({
    url: `/api/demo/erp_inv_receive/${id}`,
    method: 'get'
  })
}
export function createErpInvReceive(data) {
  return request({
    url: '/api/demo/erp_inv_receive',
    method: 'post',
    data
  })
}
export function updateErpInvReceive(id, data) {
  return request({
    url: '/api/demo/erp_inv_receive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReceive(id) {
  return request({
    url: `/api/demo/erp_inv_receive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
