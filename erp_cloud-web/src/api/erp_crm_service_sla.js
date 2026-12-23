import request, { toPageData } from '@/utils/request'

// 服务SLA记录接口：erp_crm_service_sla（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmServiceSlaList(params) {
  return request({
    url: '/api/demo/erp_crm_service_sla/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmServiceSla(params) {
  return request({
    url: '/api/demo/erp_crm_service_sla/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmServiceSlaDetail(id) {
  return request({
    url: `/api/demo/erp_crm_service_sla/${id}`,
    method: 'get'
  })
}
export function createErpCrmServiceSla(data) {
  return request({
    url: '/api/demo/erp_crm_service_sla',
    method: 'post',
    data
  })
}
export function updateErpCrmServiceSla(id, data) {
  return request({
    url: '/api/demo/erp_crm_service_sla',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmServiceSla(id) {
  return request({
    url: `/api/demo/erp_crm_service_sla/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
