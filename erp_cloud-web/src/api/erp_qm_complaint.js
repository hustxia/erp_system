import request, { toPageData } from '@/utils/request'

// 客户质量投诉接口：erp_qm_complaint（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmComplaintList(params) {
  return request({
    url: '/api/demo/erp_qm_complaint/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmComplaint(params) {
  return request({
    url: '/api/demo/erp_qm_complaint/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmComplaintDetail(id) {
  return request({
    url: `/api/demo/erp_qm_complaint/${id}`,
    method: 'get'
  })
}
export function createErpQmComplaint(data) {
  return request({
    url: '/api/demo/erp_qm_complaint',
    method: 'post',
    data
  })
}
export function updateErpQmComplaint(id, data) {
  return request({
    url: '/api/demo/erp_qm_complaint',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmComplaint(id) {
  return request({
    url: `/api/demo/erp_qm_complaint/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
