import request, { toPageData } from '@/utils/request'

// 凭证模板接口：erp_gl_voucher_template（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlVoucherTemplateList(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_template/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlVoucherTemplate(params) {
  return request({
    url: '/api/demo/erp_gl_voucher_template/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlVoucherTemplateDetail(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_template/${id}`,
    method: 'get'
  })
}
export function createErpGlVoucherTemplate(data) {
  return request({
    url: '/api/demo/erp_gl_voucher_template',
    method: 'post',
    data
  })
}
export function updateErpGlVoucherTemplate(id, data) {
  return request({
    url: '/api/demo/erp_gl_voucher_template',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlVoucherTemplate(id) {
  return request({
    url: `/api/demo/erp_gl_voucher_template/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
