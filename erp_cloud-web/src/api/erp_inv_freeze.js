import request, { toPageData } from '@/utils/request'

// 库存冻结接口：erp_inv_freeze（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvFreezeList(params) {
  return request({
    url: '/api/demo/erp_inv_freeze/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvFreeze(params) {
  return request({
    url: '/api/demo/erp_inv_freeze/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvFreezeDetail(id) {
  return request({
    url: `/api/demo/erp_inv_freeze/${id}`,
    method: 'get'
  })
}
export function createErpInvFreeze(data) {
  return request({
    url: '/api/demo/erp_inv_freeze',
    method: 'post',
    data
  })
}
export function updateErpInvFreeze(id, data) {
  return request({
    url: '/api/demo/erp_inv_freeze',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvFreeze(id) {
  return request({
    url: `/api/demo/erp_inv_freeze/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
