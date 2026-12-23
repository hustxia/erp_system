import request, { toPageData } from '@/utils/request'

// 凭证分录接口：erp_gl_voucher_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherItemList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherItem(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherItemDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_item/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherItem(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_item',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherItem(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherItem(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
