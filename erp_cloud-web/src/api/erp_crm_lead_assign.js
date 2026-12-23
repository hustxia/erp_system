import request, { toPageData } from '@/utils/request'

// 线索分配接口：erp_crm_lead_assign（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmLeadAssignList(params) {
  return request({
    url: '/api/demo/erp_crm_lead_assign/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmLeadAssign(params) {
  return request({
    url: '/api/demo/erp_crm_lead_assign/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmLeadAssignDetail(id) {
  return request({
    url: `/api/demo/erp_crm_lead_assign/${id}`,
    method: 'get'
  })
}
export function createErpCrmLeadAssign(data) {
  return request({
    url: '/api/demo/erp_crm_lead_assign',
    method: 'post',
    data
  })
}
export function updateErpCrmLeadAssign(id, data) {
  return request({
    url: '/api/demo/erp_crm_lead_assign',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmLeadAssign(id) {
  return request({
    url: `/api/demo/erp_crm_lead_assign/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
