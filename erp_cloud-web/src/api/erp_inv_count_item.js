import request, { toPageData } from '@/utils/request'

// 盘点明细接口：erp_inv_count_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvCountItemList(params) {
  return request({
    url: '/api/demo/erp_inv_count_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvCountItem(params) {
  return request({
    url: '/api/demo/erp_inv_count_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvCountItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_count_item/${id}`,
    method: 'get'
  })
}
export function createErpInvCountItem(data) {
  return request({
    url: '/api/demo/erp_inv_count_item',
    method: 'post',
    data
  })
}
export function updateErpInvCountItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_count_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvCountItem(id) {
  return request({
    url: `/api/demo/erp_inv_count_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
