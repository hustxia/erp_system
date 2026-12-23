import request, { toPageData } from '@/utils/request'

// 安全库存接口：erp_inv_safety（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvSafetyList(params) {
  return request({
    url: '/api/demo/erp_inv_safety/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvSafety(params) {
  return request({
    url: '/api/demo/erp_inv_safety/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvSafetyDetail(id) {
  return request({
    url: `/api/demo/erp_inv_safety/${id}`,
    method: 'get'
  })
}
export function createErpInvSafety(data) {
  return request({
    url: '/api/demo/erp_inv_safety',
    method: 'post',
    data
  })
}
export function updateErpInvSafety(id, data) {
  return request({
    url: '/api/demo/erp_inv_safety',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvSafety(id) {
  return request({
    url: `/api/demo/erp_inv_safety/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
