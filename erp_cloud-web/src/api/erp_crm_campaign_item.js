import request, { toPageData } from '@/utils/request'

// 活动明细接口：erp_crm_campaign_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmCampaignItemList(params) {
  return request({
    url: '/api/demo/erp_crm_campaign_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmCampaignItem(params) {
  return request({
    url: '/api/demo/erp_crm_campaign_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmCampaignItemDetail(id) {
  return request({
    url: `/api/demo/erp_crm_campaign_item/${id}`,
    method: 'get'
  })
}
export function createErpCrmCampaignItem(data) {
  return request({
    url: '/api/demo/erp_crm_campaign_item',
    method: 'post',
    data
  })
}
export function updateErpCrmCampaignItem(id, data) {
  return request({
    url: '/api/demo/erp_crm_campaign_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmCampaignItem(id) {
  return request({
    url: `/api/demo/erp_crm_campaign_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
