import request, { toPageData } from '@/utils/request'

// 资金支出接口：erp_tb_payment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbPaymentList(params) {
  return request({
    url: '/api/demo/erp_tb_payment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbPayment(params) {
  return request({
    url: '/api/demo/erp_tb_payment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbPaymentDetail(id) {
  return request({
    url: `/api/demo/erp_tb_payment/${id}`,
    method: 'get'
  })
}
export function createErpTbPayment(data) {
  return request({
    url: '/api/demo/erp_tb_payment',
    method: 'post',
    data
  })
}
export function updateErpTbPayment(id, data) {
  return request({
    url: '/api/demo/erp_tb_payment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbPayment(id) {
  return request({
    url: `/api/demo/erp_tb_payment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
