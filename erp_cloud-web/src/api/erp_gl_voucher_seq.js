import request, { toPageData } from '@/utils/request'

// 凭证号段接口：erp_gl_voucher_seq（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherSeqList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_seq/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherSeq(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_seq/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherSeqDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_seq/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherSeq(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_seq',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherSeq(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_seq',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherSeq(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_seq/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
