import request, { toPageData } from '@/utils/request'

// 销售线索接口：erp_crm_lead（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmLeadList(params) {
  return request({
    url: '/api/demo/erp_crm_lead/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmLead(params) {
  return request({
    url: '/api/demo/erp_crm_lead/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmLeadDetail(id) {
  return request({
    url: `/api/demo/erp_crm_lead/${id}`,
    method: 'get'
  })
}
export function createErpCrmLead(data) {
  return request({
    url: '/api/demo/erp_crm_lead',
    method: 'post',
    data
  })
}
export function updateErpCrmLead(id, data) {
  return request({
    url: '/api/demo/erp_crm_lead',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmLead(id) {
  return request({
    url: `/api/demo/erp_crm_lead/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
