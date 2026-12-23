import request, { toPageData } from '@/utils/request'

// 库存锁定接口：erp_inv_lock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvLockList(params) {
  return request({
    url: '/api/demo/erp_inv_lock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvLock(params) {
  return request({
    url: '/api/demo/erp_inv_lock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvLockDetail(id) {
  return request({
    url: `/api/demo/erp_inv_lock/${id}`,
    method: 'get'
  })
}
export function createErpInvLock(data) {
  return request({
    url: '/api/demo/erp_inv_lock',
    method: 'post',
    data
  })
}
export function updateErpInvLock(id, data) {
  return request({
    url: '/api/demo/erp_inv_lock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvLock(id) {
  return request({
    url: `/api/demo/erp_inv_lock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
