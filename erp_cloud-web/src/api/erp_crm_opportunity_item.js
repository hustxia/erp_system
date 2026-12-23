import request, { toPageData } from '@/utils/request'

// 商机明细接口：erp_crm_opportunity_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmOpportunityItemList(params) {
  return request({
    url: '/api/demo/erp_crm_opportunity_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmOpportunityItem(params) {
  return request({
    url: '/api/demo/erp_crm_opportunity_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmOpportunityItemDetail(id) {
  return request({
    url: `/api/demo/erp_crm_opportunity_item/${id}`,
    method: 'get'
  })
}
export function createErpCrmOpportunityItem(data) {
  return request({
    url: '/api/demo/erp_crm_opportunity_item',
    method: 'post',
    data
  })
}
export function updateErpCrmOpportunityItem(id, data) {
  return request({
    url: '/api/demo/erp_crm_opportunity_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmOpportunityItem(id) {
  return request({
    url: `/api/demo/erp_crm_opportunity_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
