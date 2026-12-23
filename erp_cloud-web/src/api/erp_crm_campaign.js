import request, { toPageData } from '@/utils/request'

// 营销活动接口：erp_crm_campaign（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmCampaignList(params) {
  return request({
    url: '/api/demo/erp_crm_campaign/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmCampaign(params) {
  return request({
    url: '/api/demo/erp_crm_campaign/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmCampaignDetail(id) {
  return request({
    url: `/api/demo/erp_crm_campaign/${id}`,
    method: 'get'
  })
}
export function createErpCrmCampaign(data) {
  return request({
    url: '/api/demo/erp_crm_campaign',
    method: 'post',
    data
  })
}
export function updateErpCrmCampaign(id, data) {
  return request({
    url: '/api/demo/erp_crm_campaign',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmCampaign(id) {
  return request({
    url: `/api/demo/erp_crm_campaign/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
