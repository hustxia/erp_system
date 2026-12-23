import request, { toPageData } from '@/utils/request'

// 客户投诉接口：erp_crm_complaint（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmComplaintList(params) {
  return request({
    url: '/api/demo/erp_crm_complaint/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmComplaint(params) {
  return request({
    url: '/api/demo/erp_crm_complaint/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmComplaintDetail(id) {
  return request({
    url: `/api/demo/erp_crm_complaint/${id}`,
    method: 'get'
  })
}
export function createErpCrmComplaint(data) {
  return request({
    url: '/api/demo/erp_crm_complaint',
    method: 'post',
    data
  })
}
export function updateErpCrmComplaint(id, data) {
  return request({
    url: '/api/demo/erp_crm_complaint',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmComplaint(id) {
  return request({
    url: `/api/demo/erp_crm_complaint/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
