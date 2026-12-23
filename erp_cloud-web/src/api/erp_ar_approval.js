import request, { toPageData } from '@/utils/request'

// 应收审批接口：erp_ar_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArApprovalList(params) {
  return request({
    url: '/api/demo/erp_ar_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArApproval(params) {
  return request({
    url: '/api/demo/erp_ar_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_ar_approval/${id}`,
    method: 'get'
  })
}
export function createErpArApproval(data) {
  return request({
    url: '/api/demo/erp_ar_approval',
    method: 'post',
    data
  })
}
export function updateErpArApproval(id, data) {
  return request({
    url: '/api/demo/erp_ar_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArApproval(id) {
  return request({
    url: `/api/demo/erp_ar_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
