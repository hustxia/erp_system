import request, { toPageData } from '@/utils/request'

// 商机接口：erp_crm_opportunity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmOpportunityList(params) {
  return request({
    url: '/api/demo/erp_crm_opportunity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmOpportunity(params) {
  return request({
    url: '/api/demo/erp_crm_opportunity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmOpportunityDetail(id) {
  return request({
    url: `/api/demo/erp_crm_opportunity/${id}`,
    method: 'get'
  })
}
export function createErpCrmOpportunity(data) {
  return request({
    url: '/api/demo/erp_crm_opportunity',
    method: 'post',
    data
  })
}
export function updateErpCrmOpportunity(id, data) {
  return request({
    url: '/api/demo/erp_crm_opportunity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmOpportunity(id) {
  return request({
    url: `/api/demo/erp_crm_opportunity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
