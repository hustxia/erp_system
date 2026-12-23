import request, { toPageData } from '@/utils/request'

// 投诉处理接口：erp_crm_complaint_handle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmComplaintHandleList(params) {
  return request({
    url: '/api/demo/erp_crm_complaint_handle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmComplaintHandle(params) {
  return request({
    url: '/api/demo/erp_crm_complaint_handle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmComplaintHandleDetail(id) {
  return request({
    url: `/api/demo/erp_crm_complaint_handle/${id}`,
    method: 'get'
  })
}
export function createErpCrmComplaintHandle(data) {
  return request({
    url: '/api/demo/erp_crm_complaint_handle',
    method: 'post',
    data
  })
}
export function updateErpCrmComplaintHandle(id, data) {
  return request({
    url: '/api/demo/erp_crm_complaint_handle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmComplaintHandle(id) {
  return request({
    url: `/api/demo/erp_crm_complaint_handle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
