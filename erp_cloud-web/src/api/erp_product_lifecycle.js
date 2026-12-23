import request, { toPageData } from '@/utils/request'

// 产品生命周期接口：erp_product_lifecycle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductLifecycleList(params) {
  return request({
    url: '/api/demo/erp_product_lifecycle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductLifecycle(params) {
  return request({
    url: '/api/demo/erp_product_lifecycle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductLifecycleDetail(id) {
  return request({
    url: `/api/demo/erp_product_lifecycle/${id}`,
    method: 'get'
  })
}
export function createErpProductLifecycle(data) {
  return request({
    url: '/api/demo/erp_product_lifecycle',
    method: 'post',
    data
  })
}
export function updateErpProductLifecycle(id, data) {
  return request({
    url: '/api/demo/erp_product_lifecycle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductLifecycle(id) {
  return request({
    url: `/api/demo/erp_product_lifecycle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
