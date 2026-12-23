import request, { toPageData } from '@/utils/request'

// 客户应收余额接口：erp_customer_ar（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerArList(params) {
  return request({
    url: '/api/demo/erp_customer_ar/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerAr(params) {
  return request({
    url: '/api/demo/erp_customer_ar/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerArDetail(id) {
  return request({
    url: `/api/demo/erp_customer_ar/${id}`,
    method: 'get'
  })
}
export function createErpCustomerAr(data) {
  return request({
    url: '/api/demo/erp_customer_ar',
    method: 'post',
    data
  })
}
export function updateErpCustomerAr(id, data) {
  return request({
    url: '/api/demo/erp_customer_ar',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerAr(id) {
  return request({
    url: `/api/demo/erp_customer_ar/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
