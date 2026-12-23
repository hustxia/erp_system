import request, { toPageData } from '@/utils/request'

// 分期收款接口：erp_ar_installment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArInstallmentList(params) {
  return request({
    url: '/api/demo/erp_ar_installment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArInstallment(params) {
  return request({
    url: '/api/demo/erp_ar_installment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArInstallmentDetail(id) {
  return request({
    url: `/api/demo/erp_ar_installment/${id}`,
    method: 'get'
  })
}
export function createErpArInstallment(data) {
  return request({
    url: '/api/demo/erp_ar_installment',
    method: 'post',
    data
  })
}
export function updateErpArInstallment(id, data) {
  return request({
    url: '/api/demo/erp_ar_installment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArInstallment(id) {
  return request({
    url: `/api/demo/erp_ar_installment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
