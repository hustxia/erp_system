import request, { toPageData } from '@/utils/request'

// 下达明细接口：erp_mrp_release_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpReleaseItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_release_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpReleaseItem(params) {
  return request({
    url: '/api/demo/erp_mrp_release_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpReleaseItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_release_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpReleaseItem(data) {
  return request({
    url: '/api/demo/erp_mrp_release_item',
    method: 'post',
    data
  })
}
export function updateErpMrpReleaseItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_release_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpReleaseItem(id) {
  return request({
    url: `/api/demo/erp_mrp_release_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
