import request, { toPageData } from '@/utils/request'

// 线索来源统计接口：erp_crm_lead_source（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmLeadSourceList(params) {
  return request({
    url: '/api/demo/erp_crm_lead_source/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmLeadSource(params) {
  return request({
    url: '/api/demo/erp_crm_lead_source/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmLeadSourceDetail(id) {
  return request({
    url: `/api/demo/erp_crm_lead_source/${id}`,
    method: 'get'
  })
}
export function createErpCrmLeadSource(data) {
  return request({
    url: '/api/demo/erp_crm_lead_source',
    method: 'post',
    data
  })
}
export function updateErpCrmLeadSource(id, data) {
  return request({
    url: '/api/demo/erp_crm_lead_source',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmLeadSource(id) {
  return request({
    url: `/api/demo/erp_crm_lead_source/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
