import request, { toPageData } from '@/utils/request'

// 凭证附件接口：erp_gl_voucher_attach（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherAttachList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_attach/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherAttach(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_attach/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherAttachDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_attach/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherAttach(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_attach',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherAttach(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_attach',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherAttach(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_attach/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
