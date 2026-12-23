import request, { toPageData } from '@/utils/request'

// 产品配方接口：erp_product_recipe（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductRecipeList(params) {
  return request({
    url: '/api/demo/erp_product_recipe/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductRecipe(params) {
  return request({
    url: '/api/demo/erp_product_recipe/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductRecipeDetail(id) {
  return request({
    url: `/api/demo/erp_product_recipe/${id}`,
    method: 'get'
  })
}
export function createErpProductRecipe(data) {
  return request({
    url: '/api/demo/erp_product_recipe',
    method: 'post',
    data
  })
}
export function updateErpProductRecipe(id, data) {
  return request({
    url: '/api/demo/erp_product_recipe',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductRecipe(id) {
  return request({
    url: `/api/demo/erp_product_recipe/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
