import request, { toPageData } from '@/utils/request'

// 产品分类接口：erp_product_category（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductCategoryList(params) {
  return request({
    url: '/api/demo/erp_product_category/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductCategory(params) {
  return request({
    url: '/api/demo/erp_product_category/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductCategoryDetail(id) {
  return request({
    url: `/api/demo/erp_product_category/${id}`,
    method: 'get'
  })
}
export function createErpProductCategory(data) {
  return request({
    url: '/api/demo/erp_product_category',
    method: 'post',
    data
  })
}
export function updateErpProductCategory(id, data) {
  return request({
    url: '/api/demo/erp_product_category',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductCategory(id) {
  return request({
    url: `/api/demo/erp_product_category/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
