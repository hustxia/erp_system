import request, { toPageData } from '@/utils/request'

// 产品属性值接口：erp_product_attribute_value（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductAttributeValueList(params) {
  return request({
    url: '/api/demo/erp_product_attribute_value/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductAttributeValue(params) {
  return request({
    url: '/api/demo/erp_product_attribute_value/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductAttributeValueDetail(id) {
  return request({
    url: `/api/demo/erp_product_attribute_value/${id}`,
    method: 'get'
  })
}
export function createErpProductAttributeValue(data) {
  return request({
    url: '/api/demo/erp_product_attribute_value',
    method: 'post',
    data
  })
}
export function updateErpProductAttributeValue(id, data) {
  return request({
    url: '/api/demo/erp_product_attribute_value',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductAttributeValue(id) {
  return request({
    url: `/api/demo/erp_product_attribute_value/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
