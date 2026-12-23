import request, { toPageData } from '@/utils/request'

// 应收凭证接口：erp_ar_voucher（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArVoucherList(params) {
  return request({
    url: '/api/demo/erp_ar_voucher/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArVoucher(params) {
  return request({
    url: '/api/demo/erp_ar_voucher/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArVoucherDetail(id) {
  return request({
    url: `/api/demo/erp_ar_voucher/${id}`,
    method: 'get'
  })
}
export function createErpArVoucher(data) {
  return request({
    url: '/api/demo/erp_ar_voucher',
    method: 'post',
    data
  })
}
export function updateErpArVoucher(id, data) {
  return request({
    url: '/api/demo/erp_ar_voucher',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArVoucher(id) {
  return request({
    url: `/api/demo/erp_ar_voucher/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
