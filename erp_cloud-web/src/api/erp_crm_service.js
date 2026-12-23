import request, { toPageData } from '@/utils/request'

// 服务工单接口：erp_crm_service（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmServiceList(params) {
  return request({
    url: '/api/demo/erp_crm_service/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmService(params) {
  return request({
    url: '/api/demo/erp_crm_service/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmServiceDetail(id) {
  return request({
    url: `/api/demo/erp_crm_service/${id}`,
    method: 'get'
  })
}
export function createErpCrmService(data) {
  return request({
    url: '/api/demo/erp_crm_service',
    method: 'post',
    data
  })
}
export function updateErpCrmService(id, data) {
  return request({
    url: '/api/demo/erp_crm_service',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmService(id) {
  return request({
    url: `/api/demo/erp_crm_service/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
