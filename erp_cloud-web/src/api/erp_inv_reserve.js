import request, { toPageData } from '@/utils/request'

// 库存预留接口：erp_inv_reserve（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvReserveList(params) {
  return request({
    url: '/api/demo/erp_inv_reserve/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvReserve(params) {
  return request({
    url: '/api/demo/erp_inv_reserve/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvReserveDetail(id) {
  return request({
    url: `/api/demo/erp_inv_reserve/${id}`,
    method: 'get'
  })
}
export function createErpInvReserve(data) {
  return request({
    url: '/api/demo/erp_inv_reserve',
    method: 'post',
    data
  })
}
export function updateErpInvReserve(id, data) {
  return request({
    url: '/api/demo/erp_inv_reserve',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvReserve(id) {
  return request({
    url: `/api/demo/erp_inv_reserve/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
