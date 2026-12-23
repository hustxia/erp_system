import request, { toPageData } from '@/utils/request'

// 退料单接口：erp_inv_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReturnList(params) {
  return request({
    url: '/api/demo/erp_inv_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReturn(params) {
  return request({
    url: '/api/demo/erp_inv_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReturnDetail(id) {
  return request({
    url: `/api/demo/erp_inv_return/${id}`,
    method: 'get'
  })
}
export function createErpInvReturn(data) {
  return request({
    url: '/api/demo/erp_inv_return',
    method: 'post',
    data
  })
}
export function updateErpInvReturn(id, data) {
  return request({
    url: '/api/demo/erp_inv_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReturn(id) {
  return request({
    url: `/api/demo/erp_inv_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
