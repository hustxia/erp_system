import request, { toPageData } from '@/utils/request'

// 入库明细接口：erp_inv_in_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvInItemList(params) {
  return request({
    url: '/api/demo/erp_inv_in_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvInItem(params) {
  return request({
    url: '/api/demo/erp_inv_in_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvInItemDetail(id) {
  return request({
    url: `/api/demo/erp_inv_in_item/${id}`,
    method: 'get'
  })
}
export function createErpInvInItem(data) {
  return request({
    url: '/api/demo/erp_inv_in_item',
    method: 'post',
    data
  })
}
export function updateErpInvInItem(id, data) {
  return request({
    url: '/api/demo/erp_inv_in_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvInItem(id) {
  return request({
    url: `/api/demo/erp_inv_in_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
