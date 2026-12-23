import request, { toPageData } from '@/utils/request'

// 物流索赔接口：erp_wms_claim（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsClaimList(params) {
  return request({
    url: '/api/demo/erp_wms_claim/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsClaim(params) {
  return request({
    url: '/api/demo/erp_wms_claim/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsClaimDetail(id) {
  return request({
    url: `/api/demo/erp_wms_claim/${id}`,
    method: 'get'
  })
}
export function createErpWmsClaim(data) {
  return request({
    url: '/api/demo/erp_wms_claim',
    method: 'post',
    data
  })
}
export function updateErpWmsClaim(id, data) {
  return request({
    url: '/api/demo/erp_wms_claim',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsClaim(id) {
  return request({
    url: `/api/demo/erp_wms_claim/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
