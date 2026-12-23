import request, { toPageData } from '@/utils/request'

// 库存解锁接口：erp_inv_unlock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvUnlockList(params) {
  return request({
    url: '/api/demo/erp_inv_unlock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvUnlock(params) {
  return request({
    url: '/api/demo/erp_inv_unlock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvUnlockDetail(id) {
  return request({
    url: `/api/demo/erp_inv_unlock/${id}`,
    method: 'get'
  })
}
export function createErpInvUnlock(data) {
  return request({
    url: '/api/demo/erp_inv_unlock',
    method: 'post',
    data
  })
}
export function updateErpInvUnlock(id, data) {
  return request({
    url: '/api/demo/erp_inv_unlock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvUnlock(id) {
  return request({
    url: `/api/demo/erp_inv_unlock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
