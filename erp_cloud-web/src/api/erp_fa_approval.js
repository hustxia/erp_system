import request, { toPageData } from '@/utils/request'

// 资产审批接口：erp_fa_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaApprovalList(params) {
  return request({
    url: '/api/demo/erp_fa_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaApproval(params) {
  return request({
    url: '/api/demo/erp_fa_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_fa_approval/${id}`,
    method: 'get'
  })
}
export function createErpFaApproval(data) {
  return request({
    url: '/api/demo/erp_fa_approval',
    method: 'post',
    data
  })
}
export function updateErpFaApproval(id, data) {
  return request({
    url: '/api/demo/erp_fa_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaApproval(id) {
  return request({
    url: `/api/demo/erp_fa_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
