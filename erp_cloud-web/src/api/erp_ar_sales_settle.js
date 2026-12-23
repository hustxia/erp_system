import request, { toPageData } from '@/utils/request'

// 销售结算接口：erp_ar_sales_settle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArSalesSettleList(params) {
  return request({
    url: '/api/demo/erp_ar_sales_settle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArSalesSettle(params) {
  return request({
    url: '/api/demo/erp_ar_sales_settle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArSalesSettleDetail(id) {
  return request({
    url: `/api/demo/erp_ar_sales_settle/${id}`,
    method: 'get'
  })
}
export function createErpArSalesSettle(data) {
  return request({
    url: '/api/demo/erp_ar_sales_settle',
    method: 'post',
    data
  })
}
export function updateErpArSalesSettle(id, data) {
  return request({
    url: '/api/demo/erp_ar_sales_settle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArSalesSettle(id) {
  return request({
    url: `/api/demo/erp_ar_sales_settle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
