import request, { toPageData } from '@/utils/request'

// 产品规格接口：erp_product_spec（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductSpecList(params) {
  return request({
    url: '/api/demo/erp_product_spec/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductSpec(params) {
  return request({
    url: '/api/demo/erp_product_spec/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductSpecDetail(id) {
  return request({
    url: `/api/demo/erp_product_spec/${id}`,
    method: 'get'
  })
}
export function createErpProductSpec(data) {
  return request({
    url: '/api/demo/erp_product_spec',
    method: 'post',
    data
  })
}
export function updateErpProductSpec(id, data) {
  return request({
    url: '/api/demo/erp_product_spec',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductSpec(id) {
  return request({
    url: `/api/demo/erp_product_spec/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
