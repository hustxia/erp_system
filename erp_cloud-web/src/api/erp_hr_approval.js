import request, { toPageData } from '@/utils/request'

// 人事审批接口：erp_hr_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrApprovalList(params) {
  return request({
    url: '/api/demo/erp_hr_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrApproval(params) {
  return request({
    url: '/api/demo/erp_hr_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_hr_approval/${id}`,
    method: 'get'
  })
}
export function createErpHrApproval(data) {
  return request({
    url: '/api/demo/erp_hr_approval',
    method: 'post',
    data
  })
}
export function updateErpHrApproval(id, data) {
  return request({
    url: '/api/demo/erp_hr_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrApproval(id) {
  return request({
    url: `/api/demo/erp_hr_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
