import request, { toPageData } from '@/utils/request'

// 收付款方式接口：erp_payment_method（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPaymentMethodList(params) {
  return request({
    url: '/api/demo/erp_payment_method/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPaymentMethod(params) {
  return request({
    url: '/api/demo/erp_payment_method/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPaymentMethodDetail(id) {
  return request({
    url: `/api/demo/erp_payment_method/${id}`,
    method: 'get'
  })
}
export function createErpPaymentMethod(data) {
  return request({
    url: '/api/demo/erp_payment_method',
    method: 'post',
    data
  })
}
export function updateErpPaymentMethod(id, data) {
  return request({
    url: '/api/demo/erp_payment_method',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPaymentMethod(id) {
  return request({
    url: `/api/demo/erp_payment_method/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
