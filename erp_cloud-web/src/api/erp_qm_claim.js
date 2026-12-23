import request, { toPageData } from '@/utils/request'

// 质量索赔接口：erp_qm_claim（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmClaimList(params) {
  return request({
    url: '/api/demo/erp_qm_claim/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmClaim(params) {
  return request({
    url: '/api/demo/erp_qm_claim/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmClaimDetail(id) {
  return request({
    url: `/api/demo/erp_qm_claim/${id}`,
    method: 'get'
  })
}
export function createErpQmClaim(data) {
  return request({
    url: '/api/demo/erp_qm_claim',
    method: 'post',
    data
  })
}
export function updateErpQmClaim(id, data) {
  return request({
    url: '/api/demo/erp_qm_claim',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmClaim(id) {
  return request({
    url: `/api/demo/erp_qm_claim/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
