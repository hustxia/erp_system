import request, { toPageData } from '@/utils/request'

// 增购机会接口：erp_crm_upsell（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmUpsellList(params) {
  return request({
    url: '/api/demo/erp_crm_upsell/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmUpsell(params) {
  return request({
    url: '/api/demo/erp_crm_upsell/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmUpsellDetail(id) {
  return request({
    url: `/api/demo/erp_crm_upsell/${id}`,
    method: 'get'
  })
}
export function createErpCrmUpsell(data) {
  return request({
    url: '/api/demo/erp_crm_upsell',
    method: 'post',
    data
  })
}
export function updateErpCrmUpsell(id, data) {
  return request({
    url: '/api/demo/erp_crm_upsell',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmUpsell(id) {
  return request({
    url: `/api/demo/erp_crm_upsell/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
