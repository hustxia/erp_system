import request, { toPageData } from '@/utils/request'

// 产品包装接口：erp_product_package（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductPackageList(params) {
  return request({
    url: '/api/demo/erp_product_package/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductPackage(params) {
  return request({
    url: '/api/demo/erp_product_package/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductPackageDetail(id) {
  return request({
    url: `/api/demo/erp_product_package/${id}`,
    method: 'get'
  })
}
export function createErpProductPackage(data) {
  return request({
    url: '/api/demo/erp_product_package',
    method: 'post',
    data
  })
}
export function updateErpProductPackage(id, data) {
  return request({
    url: '/api/demo/erp_product_package',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductPackage(id) {
  return request({
    url: `/api/demo/erp_product_package/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
