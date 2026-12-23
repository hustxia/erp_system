import request, { toPageData } from '@/utils/request'

// 维度值接口：erp_gl_dimension_value（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlDimensionValueList(params) {
  return request({
    url: '/api/demo/erp_gl_dimension_value/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlDimensionValue(params) {
  return request({
    url: '/api/demo/erp_gl_dimension_value/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlDimensionValueDetail(id) {
  return request({
    url: `/api/demo/erp_gl_dimension_value/${id}`,
    method: 'get'
  })
}
export function createErpGlDimensionValue(data) {
  return request({
    url: '/api/demo/erp_gl_dimension_value',
    method: 'post',
    data
  })
}
export function updateErpGlDimensionValue(id, data) {
  return request({
    url: '/api/demo/erp_gl_dimension_value',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlDimensionValue(id) {
  return request({
    url: `/api/demo/erp_gl_dimension_value/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
