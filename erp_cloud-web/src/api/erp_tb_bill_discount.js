import request, { toPageData } from '@/utils/request'

// 票据贴现接口：erp_tb_bill_discount（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBillDiscountList(params) {
  return request({
    url: '/api/demo/erp_tb_bill_discount/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBillDiscount(params) {
  return request({
    url: '/api/demo/erp_tb_bill_discount/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBillDiscountDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bill_discount/${id}`,
    method: 'get'
  })
}
export function createErpTbBillDiscount(data) {
  return request({
    url: '/api/demo/erp_tb_bill_discount',
    method: 'post',
    data
  })
}
export function updateErpTbBillDiscount(id, data) {
  return request({
    url: '/api/demo/erp_tb_bill_discount',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBillDiscount(id) {
  return request({
    url: `/api/demo/erp_tb_bill_discount/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
