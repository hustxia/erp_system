import request, { toPageData } from '@/utils/request'

// 销售折扣接口：erp_so_discount（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoDiscountList(params) {
  return request({
    url: '/api/demo/erp_so_discount/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoDiscount(params) {
  return request({
    url: '/api/demo/erp_so_discount/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoDiscountDetail(id) {
  return request({
    url: `/api/demo/erp_so_discount/${id}`,
    method: 'get'
  })
}
export function createErpSoDiscount(data) {
  return request({
    url: '/api/demo/erp_so_discount',
    method: 'post',
    data
  })
}
export function updateErpSoDiscount(id, data) {
  return request({
    url: '/api/demo/erp_so_discount',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoDiscount(id) {
  return request({
    url: `/api/demo/erp_so_discount/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
