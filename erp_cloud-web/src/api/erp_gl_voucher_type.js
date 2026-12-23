import request, { toPageData } from '@/utils/request'

// 凭证类型接口：erp_gl_voucher_type（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherTypeList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_type/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherType(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_type/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherTypeDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_type/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherType(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_type',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherType(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_type',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherType(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_type/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
