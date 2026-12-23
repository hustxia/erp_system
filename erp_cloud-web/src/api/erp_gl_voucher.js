import request, { toPageData } from '@/utils/request'

// 会计凭证接口：erp_gl_voucher（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucher(params) {
  return request({
    url: '/api/demo/erp_gl_voucher/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucher(data) {
  return request({
    url: '/api/demo/erp_gl_voucher',
    method: 'post',
    data
  })
}
export function updateErpGlVoucher(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucher(id) {
  return request({
    url: `/api/demo/erp_gl_voucher/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
