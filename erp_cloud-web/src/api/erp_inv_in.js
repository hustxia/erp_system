import request, { toPageData } from '@/utils/request'

// 入库单接口：erp_inv_in（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvInList(params) {
  return request({
    url: '/api/demo/erp_inv_in/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvIn(params) {
  return request({
    url: '/api/demo/erp_inv_in/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvInDetail(id) {
  return request({
    url: `/api/demo/erp_inv_in/${id}`,
    method: 'get'
  })
}
export function createErpInvIn(data) {
  return request({
    url: '/api/demo/erp_inv_in',
    method: 'post',
    data
  })
}
export function updateErpInvIn(id, data) {
  return request({
    url: '/api/demo/erp_inv_in',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvIn(id) {
  return request({
    url: `/api/demo/erp_inv_in/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
