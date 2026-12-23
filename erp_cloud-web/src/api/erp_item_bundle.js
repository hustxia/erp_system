import request, { toPageData } from '@/utils/request'

// 物料套件接口：erp_item_bundle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemBundleList(params) {
  return request({
    url: '/api/demo/erp_item_bundle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemBundle(params) {
  return request({
    url: '/api/demo/erp_item_bundle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemBundleDetail(id) {
  return request({
    url: `/api/demo/erp_item_bundle/${id}`,
    method: 'get'
  })
}
export function createErpItemBundle(data) {
  return request({
    url: '/api/demo/erp_item_bundle',
    method: 'post',
    data
  })
}
export function updateErpItemBundle(id, data) {
  return request({
    url: '/api/demo/erp_item_bundle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemBundle(id) {
  return request({
    url: `/api/demo/erp_item_bundle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
