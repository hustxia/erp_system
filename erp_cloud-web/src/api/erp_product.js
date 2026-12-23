import request, { toPageData } from '@/utils/request'

// 产品档案接口：erp_product（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductList(params) {
  return request({
    url: '/api/demo/erp_product/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProduct(params) {
  return request({
    url: '/api/demo/erp_product/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductDetail(id) {
  return request({
    url: `/api/demo/erp_product/${id}`,
    method: 'get'
  })
}
export function createErpProduct(data) {
  return request({
    url: '/api/demo/erp_product',
    method: 'post',
    data
  })
}
export function updateErpProduct(id, data) {
  return request({
    url: '/api/demo/erp_product',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProduct(id) {
  return request({
    url: `/api/demo/erp_product/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
