import request, { toPageData } from '@/utils/request'

// 凭证审批接口：erp_gl_voucher_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherApprovalList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherApproval(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_approval/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherApproval(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_approval',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherApproval(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherApproval(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
