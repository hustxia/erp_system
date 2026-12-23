import request, { toPageData } from '@/utils/request'

// 出库明细接口：erp_inv_out_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvOutItemList(params) {
  return request({
    url: '/api/demo/erp_inv_out_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvOutItem(params) {
  return request({
    url: '/api/demo/erp_inv_out_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvOutItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_out_item/${id}`,
    method: 'get'
  })
}
export function createErpInvOutItem(data) {
  return request({
    url: '/api/demo/erp_inv_out_item',
    method: 'post',
    data
  })
}
export function updateErpInvOutItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_out_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvOutItem(id) {
  return request({
    url: `/api/demo/erp_inv_out_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
