import request, { toPageData } from '@/utils/request'

// 资金凭证接口：erp_tb_voucher（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbVoucherList(params) {
  return request({
    url: '/api/demo/erp_tb_voucher/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbVoucher(params) {
  return request({
    url: '/api/demo/erp_tb_voucher/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbVoucherDetail(id) {
  return request({
    url: `/api/demo/erp_tb_voucher/${id}`,
    method: 'get'
  })
}
export function createErpTbVoucher(data) {
  return request({
    url: '/api/demo/erp_tb_voucher',
    method: 'post',
    data
  })
}
export function updateErpTbVoucher(id, data) {
  return request({
    url: '/api/demo/erp_tb_voucher',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbVoucher(id) {
  return request({
    url: `/api/demo/erp_tb_voucher/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
