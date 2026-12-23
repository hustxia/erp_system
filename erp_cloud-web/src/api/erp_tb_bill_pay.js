import request, { toPageData } from '@/utils/request'

// 应付票据接口：erp_tb_bill_pay（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBillPayList(params) {
  return request({
    url: '/api/demo/erp_tb_bill_pay/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBillPay(params) {
  return request({
    url: '/api/demo/erp_tb_bill_pay/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBillPayDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bill_pay/${id}`,
    method: 'get'
  })
}
export function createErpTbBillPay(data) {
  return request({
    url: '/api/demo/erp_tb_bill_pay',
    method: 'post',
    data
  })
}
export function updateErpTbBillPay(id, data) {
  return request({
    url: '/api/demo/erp_tb_bill_pay',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBillPay(id) {
  return request({
    url: `/api/demo/erp_tb_bill_pay/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
