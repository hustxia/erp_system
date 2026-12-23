import request, { toPageData } from '@/utils/request'

// 应付凭证接口：erp_ap_voucher（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApVoucherList(params) {
  return request({
    url: '/api/demo/erp_ap_voucher/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApVoucher(params) {
  return request({
    url: '/api/demo/erp_ap_voucher/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApVoucherDetail(id) {
  return request({
    url: `/api/demo/erp_ap_voucher/${id}`,
    method: 'get'
  })
}
export function createErpApVoucher(data) {
  return request({
    url: '/api/demo/erp_ap_voucher',
    method: 'post',
    data
  })
}
export function updateErpApVoucher(id, data) {
  return request({
    url: '/api/demo/erp_ap_voucher',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApVoucher(id) {
  return request({
    url: `/api/demo/erp_ap_voucher/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
