import request, { toPageData } from '@/utils/request'

// 品牌档案接口：erp_brand（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBrandList(params) {
  return request({
    url: '/api/demo/erp_brand/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBrand(params) {
  return request({
    url: '/api/demo/erp_brand/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBrandDetail(id) {
  return request({
    url: `/api/demo/erp_brand/${id}`,
    method: 'get'
  })
}
export function createErpBrand(data) {
  return request({
    url: '/api/demo/erp_brand',
    method: 'post',
    data
  })
}
export function updateErpBrand(id, data) {
  return request({
    url: '/api/demo/erp_brand',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBrand(id) {
  return request({
    url: `/api/demo/erp_brand/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
