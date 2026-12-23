import request, { toPageData } from '@/utils/request'

// 物料折扣接口：erp_item_discount（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemDiscountList(params) {
  return request({
    url: '/api/demo/erp_item_discount/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemDiscount(params) {
  return request({
    url: '/api/demo/erp_item_discount/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemDiscountDetail(id) {
  return request({
    url: `/api/demo/erp_item_discount/${id}`,
    method: 'get'
  })
}
export function createErpItemDiscount(data) {
  return request({
    url: '/api/demo/erp_item_discount',
    method: 'post',
    data
  })
}
export function updateErpItemDiscount(id, data) {
  return request({
    url: '/api/demo/erp_item_discount',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemDiscount(id) {
  return request({
    url: `/api/demo/erp_item_discount/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
