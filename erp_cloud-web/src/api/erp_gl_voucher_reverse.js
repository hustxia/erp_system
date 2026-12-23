import request, { toPageData } from '@/utils/request'

// 凭证冲销接口：erp_gl_voucher_reverse（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherReverseList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_reverse/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherReverse(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_reverse/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherReverseDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_reverse/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherReverse(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_reverse',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherReverse(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_reverse',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherReverse(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_reverse/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
