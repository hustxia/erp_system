import request, { toPageData } from '@/utils/request'

// 产品属性接口：erp_product_attribute（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductAttributeList(params) {
  return request({
    url: '/api/demo/erp_product_attribute/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductAttribute(params) {
  return request({
    url: '/api/demo/erp_product_attribute/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductAttributeDetail(id) {
  return request({
    url: `/api/demo/erp_product_attribute/${id}`,
    method: 'get'
  })
}
export function createErpProductAttribute(data) {
  return request({
    url: '/api/demo/erp_product_attribute',
    method: 'post',
    data
  })
}
export function updateErpProductAttribute(id, data) {
  return request({
    url: '/api/demo/erp_product_attribute',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductAttribute(id) {
  return request({
    url: `/api/demo/erp_product_attribute/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
